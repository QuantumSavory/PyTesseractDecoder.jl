@testitem "Tesseract returns original DEM indices after merging errors" begin
    using PyTesseractDecoder: tesseract, stim, np
    using PythonCall: pyconvert

    # Tesseract merges the first two errors. The middle-bit flip still has
    # zero-based index 2 in the original DEM.
    dem = stim.DetectorErrorModel("""
        error(0.01) D0 L0
        error(0.01) D0 L0
        error(0.01) D0 D1
        error(0.01) D1
        """)
    decoder = tesseract.TesseractConfig(dem=dem, det_beam=50).compile_decoder()
    syndrome = np.array([true, true])
    @test pyconvert(Vector{Int}, decoder.decode_to_errors(syndrome)) == [2]
end
