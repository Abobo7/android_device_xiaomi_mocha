#include "kk_camera_tags.h"
#include <errno.h>
#include <stdint.h>
#include <string.h>
#include <system/camera_metadata.h>

// KitKat android::CameraMetadata ABI (8 bytes, non-virtual):
//   offset 0: camera_metadata_t *mBuffer
//   offset 4: bool mLocked
struct KKCameraMetadata {
    camera_metadata_t* mBuffer;
    bool mLocked;
};

static int kk_resize(KKCameraMetadata* s, size_t exE, size_t exD) {
    if (!s->mBuffer) {
        size_t ec = exE < 16 ? 16 : exE * 2;
        size_t dc = exD < 256 ? 256 : exD * 2;
        s->mBuffer = allocate_camera_metadata(ec, dc);
        return s->mBuffer ? 0 : -ENOMEM;
    }
    size_t ec = get_camera_metadata_entry_count(s->mBuffer);
    size_t ecap = get_camera_metadata_entry_capacity(s->mBuffer);
    size_t dc = get_camera_metadata_data_count(s->mBuffer);
    size_t dcap = get_camera_metadata_data_capacity(s->mBuffer);
    if (ec + exE > ecap || dc + exD > dcap) {
        size_t nec = (ec + exE) * 2; if (nec < ecap) nec = ecap;
        size_t ndc = (dc + exD) * 2; if (ndc < dcap) ndc = dcap;
        camera_metadata_t* nb = allocate_camera_metadata(nec, ndc);
        if (!nb) return -ENOMEM;
        append_camera_metadata(nb, s->mBuffer);
        free_camera_metadata(s->mBuffer);
        s->mBuffer = nb;
    }
    return 0;
}

static int kk_upd_raw(KKCameraMetadata* s, uint32_t tag, const void* data, size_t cnt) {
    int type = get_camera_metadata_tag_type(tag);
    if (type == -1) return -EINVAL;
    size_t dsz = calculate_camera_metadata_entry_data_size(type, cnt);
    int res = kk_resize(s, 1, dsz);
    if (res != 0) return res;
    camera_metadata_entry_t e;
    res = find_camera_metadata_entry(s->mBuffer, tag, &e);
    if (res == -ENOENT) return add_camera_metadata_entry(s->mBuffer, tag, data, cnt);
    if (res == 0) return update_camera_metadata_entry(s->mBuffer, e.index, data, cnt, nullptr);
    return res;
}

static int kk_upd(KKCameraMetadata* s, uint32_t tag, const void* data, size_t cnt) {
    if (s->mLocked) return -ENOSYS;
    tag = kk_to_a10_tag(tag);
    if (tag == 0xffffffffu) return 0;
    if (tag == ANDROID_CONTROL_MAX_REGIONS && cnt == 1) {
        int32_t v = *static_cast<const int32_t*>(data);
        int32_t v3[3] = {v, v, v};
        uint8_t yes = 1;
        uint8_t depth = 4;
        kk_upd_raw(s, ANDROID_CONTROL_AE_LOCK_AVAILABLE, &yes, 1);
        kk_upd_raw(s, ANDROID_CONTROL_AWB_LOCK_AVAILABLE, &yes, 1);
        kk_upd_raw(s, ANDROID_LENS_INFO_FOCUS_DISTANCE_CALIBRATION, &yes, 1);
        kk_upd_raw(s, ANDROID_REQUEST_PIPELINE_MAX_DEPTH, &depth, 1);
        int32_t partialCount = 2;
        kk_upd_raw(s, ANDROID_REQUEST_PARTIAL_RESULT_COUNT, &partialCount, 1);
        return kk_upd_raw(s, tag, v3, 3);
    }
    return kk_upd_raw(s, tag, data, cnt);
}

extern "C" {
void _ZN7android14CameraMetadataC1Ev(KKCameraMetadata* s) { s->mBuffer = nullptr; s->mLocked = false; }
void _ZN7android14CameraMetadataD1Ev(KKCameraMetadata* s) { if (s->mBuffer) free_camera_metadata(s->mBuffer); s->mBuffer = nullptr; s->mLocked = false; }
void _ZN7android14CameraMetadata5clearEv(KKCameraMetadata* s) { if (!s->mLocked && s->mBuffer) { free_camera_metadata(s->mBuffer); s->mBuffer = nullptr; } }
const camera_metadata_t* _ZN7android14CameraMetadata10getAndLockEv(KKCameraMetadata* s) { s->mLocked = true; return s->mBuffer; }
int32_t _ZN7android14CameraMetadata6unlockEPK15camera_metadata(KKCameraMetadata* s, const camera_metadata_t* b) { if (!s->mLocked || s->mBuffer != b) return -EINVAL; s->mLocked = false; return 0; }
camera_metadata_t* _ZN7android14CameraMetadata7releaseEv(KKCameraMetadata* s) { if (s->mLocked) return nullptr; camera_metadata_t* r = s->mBuffer; s->mBuffer = nullptr; return r; }
void _ZN7android14CameraMetadata7acquireERS0_(KKCameraMetadata* s, KKCameraMetadata* o) { if (s->mLocked || o->mLocked || s == o) return; if (s->mBuffer) free_camera_metadata(s->mBuffer); s->mBuffer = o->mBuffer; o->mBuffer = nullptr; }
KKCameraMetadata* _ZN7android14CameraMetadataaSEPK15camera_metadata(KKCameraMetadata* s, const camera_metadata_t* b) { if (s->mLocked || s->mBuffer == b) return s; if (s->mBuffer) free_camera_metadata(s->mBuffer); s->mBuffer = b ? clone_camera_metadata(b) : nullptr; return s; }
KKCameraMetadata* _ZN7android14CameraMetadataaSERKS0_(KKCameraMetadata* s, const KKCameraMetadata* o) { return s == o ? s : _ZN7android14CameraMetadataaSEPK15camera_metadata(s, o->mBuffer); }
size_t _ZNK7android14CameraMetadata10entryCountEv(const KKCameraMetadata* s) { return s->mBuffer ? get_camera_metadata_entry_count(s->mBuffer) : 0; }
bool _ZNK7android14CameraMetadata7isEmptyEv(const KKCameraMetadata* s) { return !s->mBuffer || get_camera_metadata_entry_count(s->mBuffer) == 0; }
camera_metadata_entry_t _ZNK7android14CameraMetadata4findEj(const KKCameraMetadata* s, uint32_t tag) {
    camera_metadata_entry_t e; memset(&e, 0, sizeof(e));
    tag = kk_to_a10_tag(tag);
    if (tag == 0xffffffffu) return e;
    if (s->mBuffer && find_camera_metadata_entry(s->mBuffer, tag, &e) != 0) { e.count = 0; e.data.u8 = nullptr; }
    return e;
}
int _ZN7android14CameraMetadata6updateEjPKhj(KKCameraMetadata* s, uint32_t t, const uint8_t* d, size_t c) { return kk_upd(s, t, d, c); }
int _ZN7android14CameraMetadata6updateEjPKij(KKCameraMetadata* s, uint32_t t, const int32_t* d, size_t c) { return kk_upd(s, t, d, c); }
int _ZN7android14CameraMetadata6updateEjPKfj(KKCameraMetadata* s, uint32_t t, const float* d, size_t c) { return kk_upd(s, t, d, c); }
int _ZN7android14CameraMetadata6updateEjPKxj(KKCameraMetadata* s, uint32_t t, const int64_t* d, size_t c) { return kk_upd(s, t, d, c); }
int _ZN7android14CameraMetadata6updateEjPK24camera_metadata_rationalj(KKCameraMetadata* s, uint32_t t, const camera_metadata_rational_t* d, size_t c) { return kk_upd(s, t, d, c); }
}
