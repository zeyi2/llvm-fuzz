; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zve32x,+zdinx -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 42
@G.1 = global i32 -2147483648
@G.2 = global i16 32767
@G.3 = global i16 -1
@G.4 = global i64 -1
@G.5 = global i1 true
@G.6 = global <2 x i8> splat (i8 42)
@G.7 = global i1 false

declare void @buildvec_vid_v16i8(ptr)

declare void @buildvec_vid_undefelts_v16i8(ptr)

declare void @buildvec_notquite_vid_v16i8(ptr)

define void @buildvec_vid_plus_imm_v16i8(ptr %x) {
  %LGV = load i32, ptr @G, align 4
  store <16 x i8> <i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16, i8 17>, ptr %x, align 16
  %B = shl i32 %LGV, -2147483648
  store i32 %B, ptr @G.1, align 4
  ret void
}

declare void @buildvec_vid_plus_nonimm_v16i8(ptr)

declare void @buildvec_vid_mpy_imm_v16i8(ptr)

declare <4 x i8> @buildvec_vid_step2_add0_v4i8()

declare <4 x i8> @buildvec_vid_step2_add0_v4i8_undef0()

declare <4 x i8> @buildvec_vid_step2_add0_v4i8_undef1()

declare <4 x i8> @buildvec_vid_step2_add0_v4i8_undef2()

declare <4 x i8> @buildvec_vid_step2_add1_v4i8()

declare <4 x i8> @buildvec_vid_step2_add1_v4i8_undef0()

declare <4 x i8> @buildvec_vid_step2_add1_v4i8_undef1()

declare <4 x i8> @buildvec_vid_step2_add1_v4i8_undef2()

declare <4 x i8> @buildvec_vid_stepn1_add0_v4i8()

declare <4 x i8> @buildvec_vid_stepn1_add0_v4i8_undef0()

declare <4 x i8> @buildvec_vid_stepn1_add0_v4i8_undef1()

declare <4 x i8> @buildvec_vid_stepn1_add0_v4i8_undef2()

declare <4 x i8> @buildvec_vid_stepn2_add0_v4i8()

declare <4 x i8> @buildvec_vid_stepn2_add0_v4i8_undef0()

declare <4 x i8> @buildvec_vid_stepn2_add0_v4i8_undef1()

declare <4 x i8> @buildvec_vid_stepn2_add0_v4i8_undef2()

define <4 x i8> @buildvec_vid_stepn2_add3_v4i8() {
  %B = sdiv i16 1, -32768
  store i16 %B, ptr poison, align 2
  ret <4 x i8> <i8 3, i8 1, i8 -1, i8 -3>
}

declare <4 x i8> @buildvec_vid_stepn3_add3_v4i8()

declare void @buildvec_vid_stepn3_addn3_v4i32(ptr, ptr, ptr, ptr)

declare <4 x i64> @buildvec_vid_step1_add0_v4i64()

declare <4 x i64> @buildvec_vid_step2_add0_v4i64()

declare <4 x i8> @buildvec_no_vid_v4i8_0()

declare <4 x i8> @buildvec_no_vid_v4i8_1()

declare <4 x i8> @buildvec_no_vid_v4i8_2()

declare <4 x i8> @buildvec_no_vid_v4i8_3()

declare <4 x i8> @buildvec_no_vid_v4i8_4()

declare <4 x i8> @buildvec_no_vid_v4i8_5()

declare void @buildvec_dominant0_v8i16(ptr)

declare void @buildvec_dominant0_v8i16_with_end_element(ptr)

declare void @buildvec_dominant0_v8i16_with_tail(ptr)

declare void @buildvec_dominant1_v8i16(ptr)

declare <2 x i8> @buildvec_dominant0_v2i8()

define <2 x i8> @buildvec_dominant1_v2i8() {
  %A8 = alloca i1, align 1
  store i1 false, ptr %A8, align 1
  %A = alloca i64, align 8
  store i64 -1, ptr %A, align 4
  %L = load i64, ptr %A, align 4
  switch i64 %L, label %SW_D [
    i64 7355510460840315631, label %SW_C
    i64 273923190401945259, label %SW_C1
    i64 -3408987513286700398, label %SW_C2
    i64 789581633121740659, label %SW_C3
    i64 2036413265606611547, label %SW_C4
    i64 8628820020845828315, label %SW_C5
  ]

BB:                                               ; preds = %SW_C5, %SW_C4, %SW_C3, %SW_C2, %SW_C, %SW_D
  ret <2 x i8> <i8 poison, i8 -1>

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  %LGV = load i1, ptr @G.5, align 1
  br i1 %LGV, label %SW_C, label %BB

SW_C1:                                            ; preds = %0
  %LGV6 = load <2 x i8>, ptr @G.6, align 2
  ret <2 x i8> %LGV6

SW_C2:                                            ; preds = %0
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %0
  %LGV7 = load i1, ptr @G.7, align 1
  br i1 %LGV7, label %BB, label %SW_C3

SW_C4:                                            ; preds = %SW_C4, %0
  %L9 = load i1, ptr %A8, align 1
  br i1 %L9, label %SW_C4, label %BB

SW_C5:                                            ; preds = %0
  br label %BB
}

declare <2 x i8> @buildvec_dominant2_v2i8()

declare void @buildvec_dominant0_v2i32(ptr)

; Function Attrs: optsize
declare void @buildvec_dominant1_optsize_v2i32(ptr) #0

declare void @buildvec_seq_v8i8_v4i16(ptr)

declare void @buildvec_seq_v8i8_v2i32(ptr)

declare void @buildvec_seq_v16i8_v2i64(ptr)

declare void @buildvec_seq2_v16i8_v2i64(ptr)

declare void @buildvec_seq_v9i8(ptr)

declare void @buildvec_seq_v4i16_v2i32(ptr)

declare void @buildvec_vid_step1o2_v4i32(ptr, ptr, ptr, ptr, ptr, ptr, ptr)

define void @buildvec_vid_step1o2_add3_v4i16(ptr %z0, ptr %z1, ptr %z2, ptr %z3, ptr %z4, ptr %z5, ptr %z6) {
  %A = alloca ptr, align 8
  store ptr poison, ptr %A, align 8
  %G = getelementptr ptr, ptr %z5, i64 9223372036854775807
  store <4 x i16> <i16 3, i16 3, i16 4, i16 4>, ptr %z0, align 8
  store <4 x i16> <i16 3, i16 3, i16 4, i16 poison>, ptr %z1, align 8
  store <4 x i16> <i16 3, i16 poison, i16 4, i16 4>, ptr %z2, align 8
  store <4 x i16> <i16 poison, i16 3, i16 poison, i16 4>, ptr %z3, align 8
  store <4 x i16> <i16 3, i16 poison, i16 4, i16 poison>, ptr %z4, align 8
  store <4 x i16> <i16 poison, i16 3, i16 4, i16 4>, ptr %z5, align 8
  store <4 x i16> <i16 3, i16 3, i16 poison, i16 4>, ptr %z6, align 8
  store ptr %G, ptr %A, align 8
  ret void
}

declare void @buildvec_vid_stepn1o4_addn5_v8i8(ptr)

declare void @buildvec_vid_mpy_imm_v8i16(ptr)

declare void @buildvec_vid_shl_imm_v8i16(ptr)

declare <4 x i32> @splat_c3_v4i32(<4 x i32>)

declare <4 x i32> @splat_idx_v4i32(<4 x i32>, i64)

declare <8 x i16> @splat_c4_v8i16(<8 x i16>)

declare <8 x i16> @splat_idx_v8i16(<8 x i16>, i64)

declare <4 x i8> @buildvec_not_vid_v4i8_1()

define <4 x i8> @buildvec_not_vid_v4i8_2() {
  %LGV = load i64, ptr @G.4, align 4
  switch i64 %LGV, label %SW_D [
    i64 -1254915069096000278, label %SW_C
  ]

BB:                                               ; preds = %SW_C, %SW_D
  ret <4 x i8> <i8 3, i8 3, i8 1, i8 0>

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB
}

declare <16 x i8> @buildvec_not_vid_v16i8()

; Function Attrs: vscale_range(16,1024)
define <512 x i8> @buildvec_vid_v512i8_indices_overflow() #1 {
  %LGV1 = load i16, ptr @G.2, align 2
  %B = lshr i16 256, %LGV1
  store i16 %B, ptr @G.3, align 2
  ret <512 x i8> <i8 0, i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16, i8 17, i8 18, i8 19, i8 20, i8 21, i8 22, i8 23, i8 24, i8 25, i8 26, i8 27, i8 28, i8 29, i8 30, i8 31, i8 32, i8 33, i8 34, i8 35, i8 36, i8 37, i8 38, i8 39, i8 40, i8 41, i8 42, i8 43, i8 44, i8 45, i8 46, i8 47, i8 48, i8 49, i8 50, i8 51, i8 52, i8 53, i8 54, i8 55, i8 56, i8 57, i8 58, i8 59, i8 60, i8 61, i8 62, i8 63, i8 64, i8 65, i8 66, i8 67, i8 68, i8 69, i8 70, i8 71, i8 72, i8 73, i8 74, i8 75, i8 76, i8 77, i8 78, i8 79, i8 80, i8 81, i8 82, i8 83, i8 84, i8 85, i8 86, i8 87, i8 88, i8 89, i8 90, i8 91, i8 92, i8 93, i8 94, i8 95, i8 96, i8 97, i8 98, i8 99, i8 100, i8 101, i8 102, i8 103, i8 104, i8 105, i8 106, i8 107, i8 108, i8 109, i8 110, i8 111, i8 112, i8 113, i8 114, i8 115, i8 116, i8 117, i8 118, i8 119, i8 120, i8 121, i8 122, i8 123, i8 124, i8 125, i8 126, i8 127, i8 -128, i8 -127, i8 -126, i8 -125, i8 -124, i8 -123, i8 -122, i8 -121, i8 -120, i8 -119, i8 -118, i8 -117, i8 -116, i8 -115, i8 -114, i8 -113, i8 -112, i8 -111, i8 -110, i8 -109, i8 -108, i8 -107, i8 -106, i8 -105, i8 -104, i8 -103, i8 -102, i8 -101, i8 -100, i8 -99, i8 -98, i8 -97, i8 -96, i8 -95, i8 -94, i8 -93, i8 -92, i8 -91, i8 -90, i8 -89, i8 -88, i8 -87, i8 -86, i8 -85, i8 -84, i8 -83, i8 -82, i8 -81, i8 -80, i8 -79, i8 -78, i8 -77, i8 -76, i8 -75, i8 -74, i8 -73, i8 -72, i8 -71, i8 -70, i8 -69, i8 -68, i8 -67, i8 -66, i8 -65, i8 -64, i8 -63, i8 -62, i8 -61, i8 -60, i8 -59, i8 -58, i8 -57, i8 -56, i8 -55, i8 -54, i8 -53, i8 -52, i8 -51, i8 -50, i8 -49, i8 -48, i8 -47, i8 -46, i8 -45, i8 -44, i8 -43, i8 -42, i8 -41, i8 -40, i8 -39, i8 -38, i8 -37, i8 -36, i8 -35, i8 -34, i8 -33, i8 -32, i8 -31, i8 -30, i8 -29, i8 -28, i8 -27, i8 -26, i8 -25, i8 -24, i8 -23, i8 -22, i8 -21, i8 -20, i8 -19, i8 -18, i8 -17, i8 -16, i8 -15, i8 -14, i8 -13, i8 -12, i8 -11, i8 -10, i8 -9, i8 -8, i8 -7, i8 -6, i8 -5, i8 -4, i8 -3, i8 -2, i8 -1, i8 0, i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15, i8 16, i8 17, i8 18, i8 19, i8 20, i8 21, i8 22, i8 23, i8 24, i8 25, i8 26, i8 27, i8 28, i8 29, i8 30, i8 31, i8 32, i8 33, i8 34, i8 35, i8 36, i8 37, i8 38, i8 39, i8 40, i8 41, i8 42, i8 43, i8 44, i8 45, i8 46, i8 47, i8 48, i8 49, i8 50, i8 51, i8 52, i8 53, i8 54, i8 55, i8 56, i8 57, i8 58, i8 59, i8 60, i8 61, i8 62, i8 63, i8 64, i8 65, i8 66, i8 67, i8 68, i8 69, i8 70, i8 71, i8 72, i8 73, i8 74, i8 75, i8 76, i8 77, i8 78, i8 79, i8 80, i8 81, i8 82, i8 83, i8 84, i8 85, i8 86, i8 87, i8 88, i8 89, i8 90, i8 91, i8 92, i8 93, i8 94, i8 95, i8 96, i8 97, i8 98, i8 99, i8 100, i8 101, i8 102, i8 103, i8 104, i8 105, i8 106, i8 107, i8 108, i8 109, i8 110, i8 111, i8 112, i8 113, i8 114, i8 115, i8 116, i8 117, i8 118, i8 119, i8 120, i8 121, i8 122, i8 123, i8 124, i8 125, i8 126, i8 127, i8 -128, i8 -127, i8 -126, i8 -125, i8 -124, i8 -123, i8 -122, i8 -121, i8 -120, i8 -119, i8 -118, i8 -117, i8 -116, i8 -115, i8 -114, i8 -113, i8 -112, i8 -111, i8 -110, i8 -109, i8 -108, i8 -107, i8 -106, i8 -105, i8 -104, i8 -103, i8 -102, i8 -101, i8 -100, i8 -99, i8 -98, i8 -97, i8 -96, i8 -95, i8 -94, i8 -93, i8 -92, i8 -91, i8 -90, i8 -89, i8 -88, i8 -87, i8 -86, i8 -85, i8 -84, i8 -83, i8 -82, i8 -81, i8 -80, i8 -79, i8 -78, i8 -77, i8 -76, i8 -75, i8 -74, i8 -73, i8 -72, i8 -71, i8 -70, i8 -69, i8 -68, i8 -67, i8 -66, i8 -65, i8 -64, i8 -63, i8 -62, i8 -61, i8 -60, i8 -59, i8 -58, i8 -57, i8 -56, i8 -55, i8 -54, i8 -53, i8 -52, i8 -51, i8 -50, i8 -49, i8 -48, i8 -47, i8 -46, i8 -45, i8 -44, i8 -43, i8 -42, i8 -41, i8 -40, i8 -39, i8 -38, i8 -37, i8 -36, i8 -35, i8 -34, i8 -33, i8 -32, i8 -31, i8 -30, i8 -29, i8 -28, i8 -27, i8 -26, i8 -25, i8 -24, i8 -23, i8 -22, i8 -21, i8 -20, i8 -19, i8 -18, i8 -17, i8 -16, i8 -15, i8 -14, i8 -13, i8 -12, i8 -11, i8 -10, i8 -9, i8 -8, i8 -7, i8 -6, i8 -5, i8 -4, i8 -3, i8 -2, i8 -1>
}

; Function Attrs: vscale_range(16,1024)
declare <512 x i8> @buildvec_not_vid_v512i8_indices_overflow_1() #1

; Function Attrs: vscale_range(16,1024)
declare <512 x i8> @buildvec_not_vid_v512i8_indices_overflow_2() #1

declare <8 x i32> @prefix_overwrite(<8 x i32>, i32, i32, i32, i32)

declare <8 x i32> @suffix_overwrite(<8 x i32>, i32, i32, i32, i32)

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @v4xi64_exact(i64, i64, i64, i64) #2

; Function Attrs: vscale_range(2,2)
declare <8 x i64> @v8xi64_exact(i64, i64, i64, i64, i64, i64, i64, i64) #2

; Function Attrs: vscale_range(2,2)
declare <8 x i64> @v8xi64_exact_equal_halves(i64, i64, i64, i64) #2

; Function Attrs: vscale_range(2,2)
define <8 x i64> @v8xi64_exact_undef_suffix(i64 %a, i64 %b, i64 %c, i64 %d) #2 {
  %v1 = insertelement <8 x i64> poison, i64 %a, i32 0
  %B = ashr i16 1, 0
  %v2 = insertelement <8 x i64> %v1, i64 %b, i32 1
  %v3 = insertelement <8 x i64> %v2, i64 %c, i32 2
  %v4 = insertelement <8 x i64> %v3, i64 %d, i32 3
  store i16 %B, ptr poison, align 2
  ret <8 x i64> %v4
}

; Function Attrs: vscale_range(2,2)
declare <8 x i64> @v8xi64_exact_undef_prefix(i64, i64, i64, i64) #2

declare <16 x i8> @buildvec_v16i8_loads_contigous(ptr)

declare <16 x i8> @buildvec_v16i8_loads_gather(ptr)

declare <16 x i8> @buildvec_v16i8_undef_low_half(ptr)

declare <16 x i8> @buildvec_v16i8_undef_high_half(ptr)

declare <16 x i8> @buildvec_v16i8_undef_edges(ptr)

declare <16 x i8> @buildvec_v16i8_loads_undef_scattered(ptr)

declare <8 x i8> @buildvec_v8i8_pack(i8, i8, i8, i8, i8, i8, i8, i8)

declare <6 x i8> @buildvec_v6i8_pack(i8, i8, i8, i8, i8, i8)

declare <4 x i16> @buildvec_v4i16_pack(i16, i16, i16, i16)

declare <2 x i32> @buildvec_v2i32_pack(i32, i32)

declare <1 x i16> @buildvec_v1i16_pack(i16)

declare <1 x i32> @buildvec_v1i32_pack(i32)

declare <4 x i32> @buildvec_vslide1up(i32, i32)

declare <4 x i1> @buildvec_i1_splat(i1)

; Function Attrs: nounwind
declare <4 x i32> @buildvec_vredsum_slideup(<8 x i32>, <8 x i32>, <8 x i32>, <8 x i32>) #3

; Function Attrs: nounwind
declare <4 x i32> @buildvec_vredmax_slideup(<8 x i32>, <8 x i32>, <8 x i32>, <8 x i32>) #3

declare <16 x i16> @PR159294(<2 x i32>, <2 x i32>, <2 x i32>)

declare <16 x i32> @PR159294_zext(<2 x i16>, <2 x i16>, <2 x i16>)

declare <16 x i32> @PR159294_sext(<2 x i16>, <2 x i16>, <2 x i16>)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v8i32(<8 x i32>) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.umax.v8i32(<8 x i32>) #4

attributes #0 = { optsize }
attributes #1 = { vscale_range(16,1024) }
attributes #2 = { vscale_range(2,2) }
attributes #3 = { nounwind }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
