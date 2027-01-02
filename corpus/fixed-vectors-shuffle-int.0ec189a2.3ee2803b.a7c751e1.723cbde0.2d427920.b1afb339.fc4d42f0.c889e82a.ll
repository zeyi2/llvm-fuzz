; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zicond,+c,+xtheadba,+d -O0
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
@G.8 = global <4 x i256> splat (i256 42)
@G.9 = global <2 x i64> splat (i64 -1)
@G.10 = global <4 x i256> zeroinitializer
@G.11 = global <4 x i256> splat (i256 340282366920938463463374607431768211456)
@G.12 = global i256 340282366920938463463374607431768211456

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
  %A = alloca <4 x i256>, align 128
  %G6 = getelementptr i128, ptr %p, i64 0
  %LGV8 = load <4 x i256>, ptr @G.11, align 128
  %LGV2 = load <4 x i256>, ptr @G.10, align 128
  %L4 = load i8, ptr %A, align 1
  %G4 = getelementptr ptr, ptr %p, i8 %L4
  %LGV = load <2 x i64>, ptr @G.9, align 16
  %a = load <4 x i256>, ptr %p, align 128
  %B3 = shl <2 x i64> zeroinitializer, %LGV
  %G5 = getelementptr ptr, ptr %A, i8 %L4
  %LGV5 = load i256, ptr @G.12, align 4
  %B11 = sdiv <2 x i64> %LGV, %LGV
  %res = shufflevector <4 x i256> %a, <4 x i256> poison, <4 x i32> zeroinitializer
  store <4 x i256> poison, ptr %A, align 128
  %L1 = load <4 x i256>, ptr %G6, align 128
  %LGV1 = load <4 x i256>, ptr %G5, align 128
  %S = shufflevector <4 x i256> %LGV2, <4 x i256> %LGV8, <4 x i32> poison
  %G = getelementptr i32, ptr %p, i128 170141183460469231731687303715884105727
  store <2 x i64> %B11, ptr %G6, align 16
  store <4 x i256> %S, ptr %G, align 128
  store ptr %G, ptr @G.5, align 8
  %G9 = getelementptr i16, ptr %p, i64 9223372036854775807
  store ptr %G9, ptr %G6, align 8
  store <2 x i64> %B3, ptr %G, align 16
  %B7 = shl <4 x i256> %LGV2, %LGV1
  %L = load <4 x i256>, ptr %G, align 128
  store <4 x i256> %res, ptr %p, align 128
  %B = add <4 x i256> %LGV1, splat (i256 57896044618658097711785492504343953926634992332820282019728792003956564819967)
  %G3 = getelementptr ptr, ptr %G5, i128 -1
  %B5 = add <4 x i256> %LGV1, %L1
  store <4 x i256> %B7, ptr %G, align 128
  store <4 x i256> %B5, ptr %A, align 128
  store ptr %G3, ptr %G6, align 8
  %L6 = load i8, ptr %G3, align 1
  store <4 x i256> %B, ptr @G.7, align 128
  %B1 = xor <4 x i256> %LGV1, %L
  %B2 = shl <4 x i256> %LGV1, %LGV1
  store ptr %G4, ptr %G3, align 8
  store <4 x i256> %B1, ptr poison, align 128
  %I = insertelement <4 x i256> %LGV1, i256 %LGV5, i8 %L6
  store <4 x i256> %I, ptr @G.8, align 128
  store <4 x i256> %B2, ptr %G6, align 128
  %B4 = sdiv <4 x i256> %B, %LGV2
  store <4 x i256> %B4, ptr %G, align 128
  ret void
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
