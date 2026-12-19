; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zfhmin,+zcb,+xtheadba -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 32767
@G.1 = global i16 1
@G.2 = global <4 x i256> splat (i256 1)
@G.3 = global i1 false
@G.4 = global i64 -9223372036854775808
@G.5 = global i32 2147483647
@G.6 = global ptr poison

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
define <4 x i64> @m2_splat_into_identity(<4 x i64> %v1) #0 {
  %A23 = alloca <4 x i64>, align 32
  store <4 x i64> poison, ptr %A23, align 32
  %A20 = alloca i1, align 1
  store i1 true, ptr %A20, align 1
  %A17 = alloca i1, align 1
  store i1 true, ptr %A17, align 1
  %A15 = alloca i1, align 1
  store i1 false, ptr %A15, align 1
  %A13 = alloca i1, align 1
  store i1 false, ptr %A13, align 1
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i1, ptr @G.3, align 1
  %B = srem <4 x i64> %v1, %v1
  store <4 x i64> %B, ptr %A23, align 32
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %BB2, %BB1
  %res = shufflevector <4 x i64> %v1, <4 x i64> poison, <4 x i32> <i32 0, i32 0, i32 2, i32 3>
  ret <4 x i64> %res

T:                                                ; preds = %BB1, %0
  %G25 = getelementptr <4 x i64>, ptr %A23, i16 1
  %LGV2 = load i64, ptr @G.4, align 4
  %L = load i1, ptr %G25, align 1
  %B24 = srem i64 %LGV2, %LGV2
  store i64 %B24, ptr %A23, align 4
  switch i64 %LGV2, label %SW_D [
    i64 -3497124446054774115, label %SW_C
  ]

BB1:                                              ; preds = %SW_C
  br i1 %L, label %BB, label %T

F:                                                ; preds = %0
  %LGV3 = load i32, ptr @G.5, align 4
  switch i32 %LGV3, label %SW_D4 [
    i32 1979150676, label %SW_C5
    i32 -427615630, label %SW_C6
    i32 2031131898, label %SW_C7
    i32 125998623, label %SW_C8
    i32 -2098735786, label %SW_C9
    i32 938157275, label %SW_C10
    i32 96201978, label %SW_C11
  ]

BB2:                                              ; preds = %SW_C11, %SW_C10, %SW_C9, %SW_C7, %SW_C6, %SW_C5, %SW_D4
  br label %BB

SW_D:                                             ; preds = %T
  ret <4 x i64> splat (i64 -1)

SW_C:                                             ; preds = %T
  br label %BB1

SW_D4:                                            ; preds = %SW_D4, %F
  %L14 = load i1, ptr %A13, align 1
  br i1 %L14, label %BB2, label %SW_D4

SW_C5:                                            ; preds = %SW_C5, %F
  %L16 = load i1, ptr %A15, align 1
  br i1 %L16, label %SW_C5, label %BB2

SW_C6:                                            ; preds = %F
  br label %BB2

SW_C7:                                            ; preds = %SW_C7, %F
  %G = getelementptr i1, ptr %A, i1 %LGV
  %L18 = load i1, ptr %A17, align 1
  store ptr %G, ptr poison, align 8
  br i1 %L18, label %BB2, label %SW_C7

SW_C8:                                            ; preds = %F
  ret <4 x i64> splat (i64 -9223372036854775808)

SW_C9:                                            ; preds = %SW_C9, %F
  %L21 = load i1, ptr %A20, align 1
  br i1 %L21, label %SW_C9, label %BB2

SW_C10:                                           ; preds = %F
  br label %BB2

SW_C11:                                           ; preds = %F
  br label %BB2
}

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
declare <16 x i32> @m4_square_num_of_shuffles_in_chunks(<16 x i32>) #0

; Function Attrs: vscale_range(2,2)
declare <16 x i32> @m4_linear_num_of_shuffles_in_chunks(<16 x i32>) #0

; Function Attrs: vscale_range(8,8)
declare i64 @multi_chunks_shuffle(<32 x i32>) #1

; Function Attrs: vscale_range(2,2)
declare void @shuffle_i128_ldst(ptr) #0

; Function Attrs: vscale_range(2,2)
define void @shuffle_i256_ldst(ptr %p) #0 {
  %a = load <4 x i256>, ptr %p, align 128
  %res = shufflevector <4 x i256> %a, <4 x i256> poison, <4 x i32> <i32 0, i32 0, i32 3, i32 2>
  store <4 x i256> %res, ptr %p, align 128
  %B1 = sub <4 x i256> %res, %a
  %G4 = getelementptr <4 x i256>, ptr %p, i16 0
  store <4 x i256> %B1, ptr @G.2, align 128
  %LGV = load <4 x i256>, ptr @G.2, align 128
  %G = getelementptr <4 x i256>, ptr %G4, i8 1
  %B = mul <4 x i256> %res, %LGV
  store <4 x i256> %B, ptr @G.2, align 128
  store ptr %G, ptr @G.6, align 8
  ret void
}

; Function Attrs: vscale_range(4,4)
declare void @shuffle_3_input_vectors() #2

attributes #0 = { vscale_range(2,2) }
attributes #1 = { vscale_range(8,8) }
attributes #2 = { vscale_range(4,4) }
