; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zicond,+xtheadba -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <2 x i1> zeroinitializer
@G.1 = global i1 false
@G.2 = global i128 1
@G.3 = global <4 x i256> zeroinitializer
@G.4 = global i1 false
@G.5 = global ptr poison
@G.6 = global i1 true
@G.7 = global <4 x i256> splat (i256 57896044618658097711785492504343953926634992332820282019728792003956564819967)
@G.8 = global i32 0
@G.9 = global i1 false
@G.10 = global ptr poison
@G.11 = global i1 true
@G.12 = global i8 127
@G.13 = global <4 x i1> splat (i1 true)

declare <4 x i16> @shuffle_v4i16(<4 x i16>, <4 x i16>)

declare <8 x i32> @shuffle_v8i32(<8 x i32>, <8 x i32>)

declare <4 x i16> @shuffle_xv_v4i16(<4 x i16>)

declare <4 x i16> @shuffle_vx_v4i16(<4 x i16>)

declare <4 x i16> @vrgather_permute_shuffle_vu_v4i16(<4 x i16>)

declare <4 x i16> @vrgather_permute_shuffle_uv_v4i16(<4 x i16>)

declare <4 x i16> @vrgather_shuffle_vv_v4i16(<4 x i16>, <4 x i16>)

declare <4 x i16> @vrgather_shuffle_xv_v4i16(<4 x i16>)

declare <4 x i16> @vrgather_shuffle_vx_v4i16(<4 x i16>)

declare <8 x i64> @vrgather_permute_shuffle_vu_v8i64(<8 x i64>)

declare <8 x i64> @vrgather_permute_shuffle_uv_v8i64(<8 x i64>)

declare <8 x i64> @vrgather_shuffle_vv_v8i64(<8 x i64>, <8 x i64>)

declare <8 x i64> @vrgather_shuffle_xv_v8i64(<8 x i64>)

declare <8 x i64> @vrgather_shuffle_vx_v8i64(<8 x i64>)

declare <4 x i16> @shuffle_v8i16_to_vslidedown_1(<8 x i16>)

declare <4 x i16> @shuffle_v8i16_to_vslidedown_3(<8 x i16>)

declare <2 x i32> @shuffle_v4i32_to_vslidedown(<4 x i32>)

declare <4 x i8> @interleave_shuffles(<4 x i8>)

declare <8 x i8> @splat_ve4(<8 x i8>)

declare <8 x i8> @splat_ve4_ins_i0ve2(<8 x i8>)

declare <8 x i8> @splat_ve4_ins_i1ve3(<8 x i8>)

declare <8 x i8> @splat_ve2_we0(<8 x i8>, <8 x i8>)

declare <8 x i8> @splat_ve2_we0_ins_i0ve4(<8 x i8>, <8 x i8>)

declare <8 x i8> @splat_ve2_we0_ins_i0we4(<8 x i8>, <8 x i8>)

declare <8 x i8> @splat_ve2_we0_ins_i2ve4(<8 x i8>, <8 x i8>)

declare <8 x i8> @splat_ve2_we0_ins_i2we4(<8 x i8>, <8 x i8>)

declare <8 x i8> @splat_ve2_we0_ins_i2ve4_i5we6(<8 x i8>, <8 x i8>)

declare <8 x i8> @widen_splat_ve3(<4 x i8>)

declare <4 x i16> @slidedown_v4i16(<4 x i16>)

declare <8 x i32> @slidedown_v8i32(<8 x i32>)

declare <4 x i16> @slideup_v4i16(<4 x i16>)

declare <8 x i32> @slideup_v8i32(<8 x i32>)

declare <8 x i16> @splice_unary(<8 x i16>)

declare <8 x i32> @splice_unary2(<8 x i32>)

declare <8 x i16> @splice_binary(<8 x i16>, <8 x i16>)

declare <8 x i32> @splice_binary2(<8 x i32>, <8 x i32>)

declare <4 x i16> @shuffle_shuffle_vslidedown(<16 x i16>)

declare <8 x i8> @concat_4xi8_start(<8 x i8>, <8 x i8>)

declare <8 x i8> @concat_4xi8_start_undef(<8 x i8>, <8 x i8>)

declare <8 x i8> @concat_4xi8_start_undef_at_start(<8 x i8>, <8 x i8>)

declare <8 x i8> @merge_start_into_end_non_contiguous(<8 x i8>, <8 x i8>)

declare <8 x i8> @merge_end_into_end(<8 x i8>, <8 x i8>)

declare <8 x i8> @merge_start_into_middle(<8 x i8>, <8 x i8>)

declare <8 x i8> @merge_start_into_start(<8 x i8>, <8 x i8>)

declare <8 x i8> @merge_slidedown(<8 x i8>, <8 x i8>)

declare <8 x i8> @merge_non_contiguous_slideup_slidedown(<8 x i8>, <8 x i8>)

declare <8 x i8> @unmergable(<8 x i8>, <8 x i8>)

declare <8 x i32> @shuffle_v8i32_2(<8 x i32>, <8 x i32>)

declare <8 x i8> @shuffle_v64i8_v8i8(<64 x i8>)

declare <8 x i8> @shuffle_compress_singlesrc_e8(<8 x i8>)

declare <8 x i16> @shuffle_compress_singlesrc_e16(<8 x i16>)

declare <8 x i32> @shuffle_compress_singlesrc_e32(<8 x i32>)

declare <8 x i64> @shuffle_compress_singlesrc_e64(<8 x i64>)

declare <8 x i32> @shuffle_compress_singlesrc_gaps_e32(<8 x i32>)

declare <8 x i32> @shuffle_spread2_singlesrc_e32(<8 x i32>)

declare <8 x i32> @shuffle_spread2_singlesrc_e32_index1(<8 x i32>)

declare <8 x i32> @shuffle_spread2_singlesrc_e32_index2(<8 x i32>)

declare <8 x i32> @shuffle_spread3_singlesrc_e32(<8 x i32>)

declare <8 x i32> @shuffle_spread4_singlesrc_e32(<8 x i32>)

declare <16 x i8> @shuffle_spread4_singlesrc_e8_idx0(<16 x i8>)

declare <16 x i8> @shuffle_spread4_singlesrc_e8_idx1(<16 x i8>)

declare <16 x i8> @shuffle_spread4_singlesrc_e8_idx2(<16 x i8>)

declare <16 x i8> @shuffle_spread4_singlesrc_e8_idx3(<16 x i8>)

declare <16 x i8> @shuffle_spread4_singlesrc_e8_idx4(<16 x i8>)

declare <32 x i8> @shuffle_spread8_singlesrc_e8(<32 x i8>)

declare <8 x i32> @shuffle_decompress_singlesrc_e32(<8 x i32>)

declare <8 x i8> @shuffle_decompress_singlesrc_e8(<8 x i8>)

declare <8 x i32> @shuffle_repeat2_singlesrc_e32(<8 x i32>)

declare <8 x i32> @shuffle_repeat3_singlesrc_e32(<8 x i32>)

declare <8 x i32> @shuffle_repeat4_singlesrc_e32(<8 x i32>)

declare <16 x i32> @shuffle_disjoint_lanes(<16 x i32>, <16 x i32>)

declare <16 x i32> @shuffle_disjoint_lanes_one_identity(<16 x i32>, <16 x i32>)

declare <16 x i32> @shuffle_disjoint_lanes_one_broadcast(<16 x i32>, <16 x i32>)

declare <16 x i32> @shuffle_disjoint_lanes_one_splat(i32, <16 x i32>)

declare <4 x i128> @shuffle_i128(<4 x i128>)

declare void @shuffle_i128_ldst(ptr)

declare void @shuffle_i256_ldst(ptr)

; Function Attrs: nounwind
declare void @shuffle_i64_splat(ptr) #0

; Function Attrs: nounwind
declare void @shuffle_i128_splat(ptr) #0

; Function Attrs: nounwind
define void @shuffle_i256_splat(ptr %p) #0 {
  %A5 = alloca ptr, align 8
  %L9 = load i8, ptr %A5, align 1
  store ptr poison, ptr %A5, align 8
  %A15 = alloca i1, align 1
  store i1 true, ptr %A15, align 1
  %G10 = getelementptr bfloat, ptr %p, i64 0
  %LGV = load i32, ptr @G.8, align 4
  %A = alloca <4 x i256>, align 128
  %L12 = load i32, ptr %A, align 4
  %C11 = icmp uge i32 %LGV, %LGV
  %G6 = getelementptr <8 x i8>, ptr %A, i8 42
  store <4 x i256> poison, ptr %A, align 128
  %B12 = shl i8 %L9, 1
  %LGV1 = load <4 x i256>, ptr @G.3, align 128
  %B13 = mul i32 %L12, %LGV
  %a = load <4 x i256>, ptr %p, align 128
  %G9 = getelementptr <8 x i8>, ptr %p, i8 -1
  %G = getelementptr i32, ptr %p, i128 170141183460469231731687303715884105727
  %L1 = load <4 x i256>, ptr %G, align 128
  %B4 = shl i128 18446744073709551616, 18446744073709551616
  %L = load <4 x i256>, ptr %G, align 128
  %res = shufflevector <4 x i256> %a, <4 x i256> poison, <4 x i32> zeroinitializer
  store <4 x i256> %res, ptr %p, align 128
  %B1 = xor <4 x i256> %LGV1, %L
  %B = add <4 x i256> %a, %L1
  %C5 = icmp sgt i128 -1, %B4
  %G3 = getelementptr <4 x i256>, ptr %p, i128 42
  %I = insertelement <4 x i256> %res, i256 0, i16 1
  store <4 x i256> %B1, ptr poison, align 128
  %G8 = getelementptr <4 x i32>, ptr %G3, i32 42
  %L16 = load i1, ptr %A15, align 1
  store i8 %B12, ptr @G.12, align 1
  br i1 %L16, label %T, label %F

BB:                                               ; preds = %F, %BB6
  store ptr %G, ptr @G.5, align 8
  store <4 x i256> %I, ptr @G.7, align 128
  store <4 x i256> %B, ptr %A, align 128
  store ptr %G3, ptr @G.5, align 8
  %C = icmp sgt i32 %B13, %LGV
  store ptr %G6, ptr @G.5, align 8
  store ptr %G9, ptr %G, align 8
  store i1 %C, ptr @G.9, align 1
  store i1 %C5, ptr @G.4, align 1
  store ptr %G8, ptr @G.5, align 8
  store ptr %G10, ptr @G.10, align 8
  %B6 = or i32 42, %L12
  store i1 %C11, ptr @G.11, align 1
  store i32 %B6, ptr %A15, align 4
  ret void

T:                                                ; preds = %0
  %B10 = add <4 x i256> %a, splat (i256 340282366920938463463374607431768211456)
  %B2 = srem <4 x i256> %L1, %res
  %C14 = fcmp ogt <4 x float> splat (float 4.200000e+01), splat (float 4.200000e+01)
  %B11 = and i8 0, 1
  store <4 x i1> %C14, ptr @G.13, align 1
  switch i8 %B11, label %SW_D [
    i8 -106, label %SW_C
    i8 58, label %SW_C7
    i8 -100, label %SW_C8
  ]

BB6:                                              ; preds = %SW_C8, %SW_C7, %SW_C
  store <4 x i256> %B10, ptr %A15, align 128
  %B16 = udiv <4 x i256> %L, splat (i256 340282366920938463463374607431768211456)
  store i8 %B11, ptr @G.12, align 1
  store <4 x i256> %B2, ptr @G.7, align 128
  store <4 x i256> %B16, ptr @G.7, align 128
  br label %BB

F:                                                ; preds = %0
  %G4 = getelementptr ptr, ptr %p, i8 1
  %B8 = lshr exact i64 -9223372036854775808, 1
  store i64 %B8, ptr poison, align 4
  store ptr %G4, ptr %A5, align 8
  br label %BB

SW_D:                                             ; preds = %T
  ret void

SW_C:                                             ; preds = %T
  br label %BB6

SW_C7:                                            ; preds = %T
  br label %BB6

SW_C8:                                            ; preds = %T
  br label %BB6
}

declare <16 x i32> @shuffle_m1_prefix(<16 x i32>)

declare <16 x i32> @shuffle_m2_prefix(<16 x i32>)

declare <4 x i16> @vmerge_1(<4 x i16>)

declare <4 x i16> @vmerge_2(<4 x i16>)

declare <4 x i16> @vmerge_3(<4 x i16>)

; Function Attrs: nounwind
declare <8 x i64> @shuffle_v8i164_span_splat(<8 x i64>) #0

; Function Attrs: nounwind
declare <8 x i64> @shuffle_v8i64_span_splat_neg(<8 x i64>) #0

declare <8 x i32> @shuffle_v8i32_locally_repeating_neg(<8 x i32>)

declare <8 x i8> @identity_splat0(<8 x i8>)

declare <8 x i8> @identity_splat2(<8 x i8>)

declare <8 x i8> @vmerge_vxm(<8 x i8>, i8)

declare <8 x i8> @vmerge_vxm2(<8 x i8>, i8)

declare <8 x i8> @vmerge_vxm3(<8 x i8>, i8)

declare <4 x i40> @pr190605(<4 x i40>)

attributes #0 = { nounwind }
