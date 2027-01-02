; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+c -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 0
@G.1 = global i1 false
@G.2 = global i16 0
@G.3 = global bfloat 1.000000e+00
@G.4 = global i16 32767
@G.5 = global i1 false

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_0(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_in_chunks(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <8 x i64> @m4_splat_in_chunks(<8 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_with_tail(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_pair_swap_vl4(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <8 x i32> @m2_pair_swap_vl8(<8 x i32>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_into_identity(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_broadcast_i128(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <8 x i64> @m4_broadcast_i128(<8 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_two_source(<4 x i64>, <4 x i64>) #0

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
define <16 x i32> @m4_square_num_of_shuffles_in_chunks(<16 x i32> %0) #0 {
entry:
  %LGV1 = load i16, ptr @G.2, align 2
  %LGV = load i8, ptr @G, align 1
  switch i16 %LGV1, label %SW_D [
    i16 12277, label %SW_C
    i16 -13973, label %SW_C2
    i16 -25467, label %SW_C3
  ]

BB:                                               ; preds = %SW_C3, %SW_C2, %SW_C
  %LGV6 = load bfloat, ptr @G.3, align 2
  %C = icmp slt i8 %LGV, 0
  %1 = shufflevector <16 x i32> %0, <16 x i32> poison, <16 x i32> <i32 0, i32 5, i32 8, i32 12, i32 1, i32 4, i32 9, i32 13, i32 2, i32 6, i32 10, i32 14, i32 3, i32 7, i32 11, i32 15>
  %B7 = fsub bfloat +qnan, %LGV6
  store i1 %C, ptr @G.1, align 1
  store bfloat %B7, ptr @G.3, align 2
  ret <16 x i32> %1

SW_D:                                             ; preds = %entry
  ret <16 x i32> %0

SW_C:                                             ; preds = %entry
  %B5 = and <16 x i32> %0, splat (i32 -2147483648)
  store <16 x i32> %B5, ptr poison, align 64
  br label %BB

SW_C2:                                            ; preds = %entry
  %LGV8 = load i16, ptr @G.4, align 2
  %C9 = icmp eq i16 %LGV1, %LGV8
  store i1 %C9, ptr @G.1, align 1
  br label %BB

SW_C3:                                            ; preds = %entry
  %B = fsub bfloat +qnan, 3.389530e+38
  store bfloat %B, ptr poison, align 2
  br label %BB
}

; Function Attrs: vscale_range(2,2)
declare <16 x i32> @m4_linear_num_of_shuffles_in_chunks(<16 x i32>) #0

; Function Attrs: vscale_range(8,8)
declare i64 @multi_chunks_shuffle(<32 x i32>) #1

; Function Attrs: vscale_range(2,2)
declare void @shuffle_i128_ldst(ptr) #0

; Function Attrs: vscale_range(2,2)
define void @shuffle_i256_ldst(ptr %p) #0 {
  %A = alloca <4 x i256>, align 128
  %L2 = load i8, ptr %A, align 1
  store <4 x i256> poison, ptr %A, align 128
  %a = load <4 x i256>, ptr %p, align 128
  %res = shufflevector <4 x i256> %a, <4 x i256> poison, <4 x i32> <i32 0, i32 0, i32 3, i32 2>
  %B = shl <4 x i256> %res, %res
  %C = icmp ule i8 42, %L2
  store <4 x i256> %res, ptr %p, align 128
  %B1 = and <4 x i256> %res, %B
  store <4 x i256> %B, ptr poison, align 128
  store <4 x i256> %B1, ptr %A, align 128
  store i1 %C, ptr @G.5, align 1
  ret void
}

; Function Attrs: vscale_range(4,4)
declare void @shuffle_3_input_vectors() #2

attributes #0 = { vscale_range(2,2) }
attributes #1 = { vscale_range(8,8) }
attributes #2 = { vscale_range(4,4) }
