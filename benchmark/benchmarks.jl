using BenchmarkTools
using PyTesseractDecoder: tesseract, stim, np

const SUITE = BenchmarkGroup()

# A flip on the middle bit of a three-bit repetition code triggers both detectors.
dem = stim.DetectorErrorModel("""
    error(0.01) D0 L0
    error(0.01) D0 D1
    error(0.01) D1
    """)
decoder = tesseract.TesseractConfig(dem=dem, det_beam=50).compile_decoder()
decode_to_errors = decoder.decode_to_errors
syndrome = np.array([true, true])

SUITE["tesseract"] = BenchmarkGroup(["tesseract"])
SUITE["tesseract"]["decode_to_errors"] = @benchmarkable $decode_to_errors($syndrome) evals=1
