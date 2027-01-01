@testitem "Tesseract decodes a middle-bit flip" begin
    using PyTesseractDecoder: tesseract, stim, np
    using PythonCall: pyconvert

    # The middle bit triggers both detectors and has zero-based error index 1.
    dem = stim.DetectorErrorModel("""
        error(0.01) D0 L0
        error(0.01) D0 D1
        error(0.01) D1
        """)
    decoder = tesseract.TesseractConfig(dem=dem, det_beam=50).compile_decoder()
    syndrome = np.array([true, true])
    @test pyconvert(Vector{Int}, decoder.decode_to_errors(syndrome)) == [1]
end
