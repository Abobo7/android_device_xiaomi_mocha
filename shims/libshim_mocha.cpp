#include <sys/eventfd.h>
#include <unistd.h>
#include <new>
#include <utils/RefBase.h>
#include <utils/StrongPointer.h>
/*
 * Clean-room compatibility shim for Xiaomi Mi Pad 1 (mocha / Tegra K1)
 * Bridges Android 4.4.4 KitKat NVIDIA Tegra blobs to Android 10 (API 29)
 * without modifying any proprietary vendor binary.
 */
#include <stdint.h>
#include <string.h>
#include <android/log.h>
#include <cutils/native_handle.h>
#include <ui/GraphicBuffer.h>
#include <ui/Fence.h>

extern "C" {

/* Legacy Android atomic intrinsics used by gralloc.tegra.so, hwcomposer.tegra.so, libnvgr.so */
int32_t android_atomic_inc(volatile int32_t* addr) {
    return __atomic_fetch_add(addr, 1, __ATOMIC_SEQ_CST);
}

int32_t android_atomic_dec(volatile int32_t* addr) {
    return __atomic_fetch_sub(addr, 1, __ATOMIC_SEQ_CST);
}

int32_t android_atomic_acquire_load(volatile const int32_t* addr) {
    return __atomic_load_n(addr, __ATOMIC_ACQUIRE);
}

void android_atomic_release_store(int32_t value, volatile int32_t* addr) {
    __atomic_store_n(addr, value, __ATOMIC_RELEASE);
}

void android_atomic_acquire_store(int32_t value, volatile int32_t* addr) {
    __atomic_store_n(addr, value, __ATOMIC_RELEASE);
}

/* Re-export __android_log_print so blobs that omit DT_NEEDED liblog.so resolve cleanly */
int __shim_force_liblog_ref() {
    return __android_log_print(ANDROID_LOG_VERBOSE, "libshim_mocha", "init");
}

} // extern "C"

namespace android {

/* Minimal no-op android::CallStack for libglcore.so debug-trace references */
class CallStack {
public:
    CallStack(const char* logtag, int32_t ignoreDepth, int32_t maxDepth);
    ~CallStack();
};

CallStack::CallStack(const char*, int32_t, int32_t) {}
CallStack::~CallStack() {}

/*
 * KitKat 7-argument GraphicBuffer constructor used by hwcomposer.tegra.so:
 *   GraphicBuffer(uint32_t w, uint32_t h, PixelFormat format,
 *                 uint32_t usage, uint32_t stride,
 *                 native_handle_t* handle, bool keepOwnership)
 * Mangled symbol: _ZN7android13GraphicBufferC1EjjijjP13native_handleb
 */
extern "C" void _ZN7android13GraphicBufferC1EjjijjP13native_handleb(
    void* self,
    uint32_t inWidth,
    uint32_t inHeight,
    int32_t inFormat,
    uint32_t inUsage,
    uint32_t inStride,
    native_handle_t* inHandle,
    bool keepOwnership)
{
    GraphicBuffer::HandleWrapMethod method =
        keepOwnership ? GraphicBuffer::TAKE_HANDLE : GraphicBuffer::WRAP_HANDLE;
    new (self) GraphicBuffer(
        inHandle,
        method,
        inWidth,
        inHeight,
        static_cast<PixelFormat>(inFormat),
        1 /* inLayerCount */,
        static_cast<uint64_t>(inUsage),
        inStride);
}

} // namespace android

/* Camera HAL (camera.tegra.so) Android 10 ABI shims */
namespace android {


extern "C" int32_t _ZN7android5Fence4waitEj(Fence* self, unsigned int timeout) {
    return self->wait(static_cast<int>(timeout));
}

extern "C" void _ZN7android5FenceD1Ev(Fence* self) {
    (void)self;
}

/* No-op SensorManager/SensorEventQueue stubs for legacy camera.tegra.so stabilization metadata */
extern "C" void* _ZN7android9SingletonINS_13SensorManagerEE5sLockE[4] = {0};
extern "C" void* _ZN7android9SingletonINS_13SensorManagerEE9sInstanceE = nullptr;
extern "C" void _ZN7android13SensorManagerC1Ev(void*) {}
extern "C" void* _ZN7android13SensorManager16getDefaultSensorEi(void*, int) { return nullptr; }
class DummySensorEventQueue : public android::RefBase {
public:
    int mFd;
    DummySensorEventQueue() : mFd(eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC)) {}
    ~DummySensorEventQueue() override { if (mFd >= 0) close(mFd); }
};
extern "C" void _ZN7android13SensorManager16createEventQueueEv(android::sp<android::RefBase>* sret, void*) {
    if (sret) new (sret) android::sp<android::RefBase>(new DummySensorEventQueue());
}
extern "C" int _ZNK7android16SensorEventQueue12enableSensorEPKNS_6SensorE(const void*, const void*) { return 0; }
extern "C" int _ZNK7android16SensorEventQueue13disableSensorEPKNS_6SensorE(const void*, const void*) { return 0; }
extern "C" int _ZNK7android16SensorEventQueue12setEventRateEPKNS_6SensorEx(const void*, const void*, int64_t) { return 0; }
extern "C" int _ZNK7android16SensorEventQueue5getFdEv(const void* self) {
    return self ? static_cast<const DummySensorEventQueue*>(self)->mFd : -1;
}
extern "C" ssize_t _ZN7android16SensorEventQueue4readEP12ASensorEventj(void*, void*, size_t) { return 0; }

} // namespace android
