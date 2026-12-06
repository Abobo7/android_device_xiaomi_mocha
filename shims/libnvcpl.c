#include <stddef.h>
#include <stdint.h>

/*
 * Clean-room replacement for KitKat libnvcpl.so (NVIDIA App Profile client).
 * Stock KitKat libnvcpl.so allocates Android 4.4 android::Parcel on the stack,
 * which overflows when linked against Android 10 libbinder.so.
 * Returning NvError_NotSupported (0x00030006) tells libEGL_tegra_impl.so that
 * no custom app profile override is present, using default driver settings.
 */
#define NVERROR_NOT_SUPPORTED 0x00030006

int NvCplGetAppProfileSettingInt(const char *app, const char *setting, int *val) {
    (void)app; (void)setting; (void)val;
    return NVERROR_NOT_SUPPORTED;
}

int NvCplGetAppProfileSettingString(const char *app, const char *setting, char *buf, size_t size) {
    (void)app; (void)setting; (void)buf; (void)size;
    return NVERROR_NOT_SUPPORTED;
}

int NvCplGetOpenGlAppProfileSettingInt(const char *app, const char *setting, int *val) {
    (void)app; (void)setting; (void)val;
    return NVERROR_NOT_SUPPORTED;
}

int NvCplGetOpenGlAppProfileSettingString(const char *app, const char *setting, char *buf, size_t size) {
    (void)app; (void)setting; (void)buf; (void)size;
    return NVERROR_NOT_SUPPORTED;
}

int NvCplInject(const char *a, const char *b) {
    (void)a; (void)b;
    return 0;
}

int NvCplSetSysProperty(const char *prop, const char *val) {
    (void)prop; (void)val;
    return 0;
}
