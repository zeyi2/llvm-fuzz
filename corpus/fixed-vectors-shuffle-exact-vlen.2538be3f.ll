; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> splat (float 1.401300e-45)
@G.1 = global i8 1
@G.2 = global i8 -1
@G.3 = global i16 0
@G.4 = global i1 true
@G.5 = global <4 x i256> splat (i256 -57896044618658097711785492504343953926634992332820282019728792003956564819968)
@G.6 = global <4 x i64> splat (i64 -1)
@G.7 = global <4 x i1> zeroinitializer
@G.8 = global i32 0

; Function Attrs: vscale_range(2,2)
define <4 x i64> @m2_splat_0(<4 x i64> %v1) #0 {
  %LGV = load i8, ptr @G.1, align 1
  %res = shufflevector <4 x i64> %v1, <4 x i64> poison, <4 x i32> zeroinitializer
  %B = udiv i8 %LGV, 16
  store i8 %B, ptr @G.2, align 1
  ret <4 x i64> %res
}

; Function Attrs: vscale_range(2,2)
define <4 x i64> @m2_splat_in_chunks(<4 x i64> %v1) #0 {
  %LGV1 = load <4 x i64>, ptr @G.6, align 32
  %C = icmp eq <4 x i64> %v1, %LGV1
  %res = shufflevector <4 x i64> %v1, <4 x i64> poison, <4 x i32> <i32 0, i32 0, i32 2, i32 2>
  store <4 x i1> %C, ptr @G.7, align 1
  ret <4 x i64> %res
}

; Function Attrs: vscale_range(2,2)
declare <8 x i64> @m4_splat_in_chunks(<8 x i64>) #0

; Function Attrs: vscale_range(2,2)
define <4 x i64> @m2_splat_with_tail(<4 x i64> %v1) #0 {
  %A7 = alloca i1, align 1
  store i1 true, ptr %A7, align 1
  %A = alloca i8, align 1
  store i8 42, ptr %A, align 1
  %L = load i8, ptr %A, align 1
  switch i8 %L, label %SW_D [
    i8 98, label %SW_C
    i8 -116, label %SW_C1
    i8 -108, label %SW_C2
    i8 86, label %SW_C3
    i8 100, label %SW_C4
    i8 62, label %SW_C5
  ]

BB:                                               ; preds = %SW_C5, %SW_C4, %SW_C3, %SW_C2, %SW_C1, %SW_D
  %res = shufflevector <4 x i64> %v1, <4 x i64> poison, <4 x i32> <i32 0, i32 0, i32 2, i32 3>
  ret <4 x i64> %res

SW_D:                                             ; preds = %SW_D, %0
  %LGV = load i1, ptr @G.4, align 1
  br i1 %LGV, label %SW_D, label %BB

SW_C:                                             ; preds = %0
  ret <4 x i64> zeroinitializer

SW_C1:                                            ; preds = %SW_C1, %0
  %LGV6 = load i1, ptr @G.4, align 1
  %L8 = load i1, ptr %A7, align 1
  br i1 %L8, label %BB, label %SW_C1

SW_C2:                                            ; preds = %0
  br label %BB

SW_C3:                                            ; preds = %0
  br label %BB

SW_C4:                                            ; preds = %0
  br label %BB

SW_C5:                                            ; preds = %0
  br label %BB
}

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_pair_swap_vl4(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
define <8 x i32> @m2_pair_swap_vl8(<8 x i32> %v1) #0 {
  %E = extractelement <8 x i32> %v1, i64 42
  %res = shufflevector <8 x i32> %v1, <8 x i32> poison, <8 x i32> <i32 1, i32 0, i32 3, i32 2, i32 5, i32 4, i32 7, i32 6>
  store i32 %E, ptr @G.8, align 4
  ret <8 x i32> %res
}

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_into_identity(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_broadcast_i128(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <8 x i64> @m4_broadcast_i128(<8 x i64>) #0

; Function Attrs: vscale_range(2,2)
define <4 x i64> @m2_splat_two_source(<4 x i64> %v1, <4 x i64> %v2) #0 {
  %B = lshr i16 42, 32767
  %res = shufflevector <4 x i64> %v1, <4 x i64> %v2, <4 x i32> <i32 0, i32 0, i32 7, i32 7>
  store i16 %B, ptr @G.3, align 2
  ret <4 x i64> %res
}

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_into_identity_two_source_v2_hi(<4 x i64>, <4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_into_slide_two_source_v2_lo(<4 x i64>, <4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_into_slide_two_source(<4 x i64>, <4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare void @shuffle1(ptr, ptr) #0

; Function Attrs: vscale_range(2,2)
declare <16 x float> @shuffle2(<4 x float>) #0

; Function Attrs: vscale_range(2,2)
declare i64 @extract_any_extend_vector_inreg_v16i64(<16 x i64>, i32) #0

; Function Attrs: vscale_range(2,2)
declare <4 x double> @shuffles_add(<4 x double>, <4 x double>) #0

; Function Attrs: vscale_range(2,2)
declare <16 x i32> @m4_square_num_of_shuffles_in_chunks(<16 x i32>) #0

; Function Attrs: vscale_range(2,2)
define <16 x i32> @m4_linear_num_of_shuffles_in_chunks(<16 x i32> %0) #0 {
entry:
  %LGV = load <4 x float>, ptr @G, align 16
  %1 = shufflevector <16 x i32> %0, <16 x i32> poison, <16 x i32> <i32 poison, i32 poison, i32 8, i32 12, i32 poison, i32 poison, i32 poison, i32 poison, i32 2, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 11, i32 poison>
  %C = fcmp false <4 x float> splat (float +inf), %LGV
  store <4 x i1> %C, ptr poison, align 1
  ret <16 x i32> %1
}

; Function Attrs: vscale_range(8,8)
declare i64 @multi_chunks_shuffle(<32 x i32>) #1

; Function Attrs: vscale_range(2,2)
declare void @shuffle_i128_ldst(ptr) #0

; Function Attrs: vscale_range(2,2)
define void @shuffle_i256_ldst(ptr %p) #0 {
  %a = load <4 x i256>, ptr %p, align 128
  %res = shufflevector <4 x i256> %a, <4 x i256> poison, <4 x i32> <i32 0, i32 0, i32 3, i32 2>
  store <4 x i256> %res, ptr %p, align 128
  %B = urem <4 x i256> %res, splat (i256 -57896044618658097711785492504343953926634992332820282019728792003956564819968)
  store <4 x i256> %B, ptr @G.5, align 128
  ret void
}

; Function Attrs: vscale_range(4,4)
declare void @shuffle_3_input_vectors() #2

attributes #0 = { vscale_range(2,2) }
attributes #1 = { vscale_range(8,8) }
attributes #2 = { vscale_range(4,4) }
