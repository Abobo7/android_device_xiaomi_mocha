// Clean-room no-op shim for Xiaomi Mi Pad 1 (mocha) libbeautify.so
// Eliminates transitive dependency on KitKat libFaceProc.so (which has ARM text relocations).

struct NvCameraHal3Cuda;
struct NvMMBufferRec;

int RecoFaceInit() { return 0; }
int RecoFaceClear() { return 0; }
int RecoFaceAnalyze(unsigned char*, unsigned char*, int, int, int, int, int, int, float) { return 0; }
int RecoFaceFinalize() { return 0; }

class SkinBeautifier {
public:
    explicit SkinBeautifier(bool);
    int setCamParam(int, int, bool);
    int setRectArray(int*);
    int setParamArray(int*);
    int setCudaPreview(NvCameraHal3Cuda*, NvMMBufferRec*);
    int updatePostParams();
    int cudaProcessPriview();
    int enable(bool);
    int process(unsigned char*, int, int, int, unsigned char*, unsigned char*, int, int, bool, bool);
    int setCuda(NvCameraHal3Cuda*, NvMMBufferRec*);
    int setParam(int, int, int, int);
};

SkinBeautifier::SkinBeautifier(bool) {}
int SkinBeautifier::setCamParam(int, int, bool) { return 0; }
int SkinBeautifier::setRectArray(int*) { return 0; }
int SkinBeautifier::setParamArray(int*) { return 0; }
int SkinBeautifier::setCudaPreview(NvCameraHal3Cuda*, NvMMBufferRec*) { return 0; }
int SkinBeautifier::updatePostParams() { return 0; }
int SkinBeautifier::cudaProcessPriview() { return 0; }
int SkinBeautifier::enable(bool) { return 0; }
int SkinBeautifier::process(unsigned char*, int, int, int, unsigned char*, unsigned char*, int, int, bool, bool) { return 0; }
int SkinBeautifier::setCuda(NvCameraHal3Cuda*, NvMMBufferRec*) { return 0; }
int SkinBeautifier::setParam(int, int, int, int) { return 0; }

namespace android {
class Watermark {
public:
    Watermark();
    int watermark_execute(unsigned char*, unsigned char*, unsigned char*, int, int, int, int);
};

Watermark::Watermark() {}
int Watermark::watermark_execute(unsigned char*, unsigned char*, unsigned char*, int, int, int, int) { return 0; }
}  // namespace android
