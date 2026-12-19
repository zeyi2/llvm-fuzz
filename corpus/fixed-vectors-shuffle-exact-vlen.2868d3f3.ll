; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <32 x i64> splat (i64 -1)
@G.1 = global <8 x i32> splat (i32 -2147483648)
@G.2 = global <8 x i32> splat (i32 65536)
@G.3 = global <4 x i256> splat (i256 42)
@G.4 = global <2 x i64> splat (i64 -9223372036854775808)
@G.5 = global <2 x i64> zeroinitializer
@G.6 = global <2 x i1> zeroinitializer
@G.7 = global i64 -1
@G.8 = global i1 false
@G.9 = global i1 false
@G.10 = global i1 true

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_0(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_in_chunks(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <8 x i64> @m4_splat_in_chunks(<8 x i64>) #0

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_with_tail(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
define <4 x i64> @m2_pair_swap_vl4(<4 x i64> %v1) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %E = extractelement <vscale x 4 x i1> zeroinitializer, i64 0
  %res = shufflevector <4 x i64> %v1, <4 x i64> poison, <4 x i32> <i32 1, i32 0, i32 3, i32 2>
  store i1 %E, ptr %A, align 1
  ret <4 x i64> %res
}

; Function Attrs: vscale_range(2,2)
define <8 x i32> @m2_pair_swap_vl8(<8 x i32> %v1) #0 {
  %LGV = load <8 x i32>, ptr @G.1, align 32
  %B = shl <8 x i32> %v1, %LGV
  %res = shufflevector <8 x i32> %v1, <8 x i32> poison, <8 x i32> <i32 1, i32 0, i32 3, i32 2, i32 5, i32 4, i32 7, i32 6>
  store <8 x i32> %B, ptr @G.2, align 32
  ret <8 x i32> %res
}

; Function Attrs: vscale_range(2,2)
declare <4 x i64> @m2_splat_into_identity(<4 x i64>) #0

; Function Attrs: vscale_range(2,2)
define <4 x i64> @m2_broadcast_i128(<4 x i64> %v1) #0 {
  %LGV1 = load <2 x i64>, ptr @G.5, align 16
  %LGV = load <2 x i64>, ptr @G.4, align 16
  %C = icmp sge <2 x i64> %LGV, %LGV1
  %res = shufflevector <4 x i64> %v1, <4 x i64> poison, <4 x i32> <i32 0, i32 1, i32 0, i32 1>
  store <2 x i1> %C, ptr @G.6, align 1
  ret <4 x i64> %res
}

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
define void @shuffle1(ptr %explicit_0, ptr %explicit_1) #0 {
  %LGV = load i1, ptr @G.9, align 1
  %B = ashr i1 false, %LGV
  %1 = getelementptr i32, ptr %explicit_0, i64 63
  %2 = load <3 x i32>, ptr %1, align 1
  %3 = shufflevector <3 x i32> %2, <3 x i32> poison, <2 x i32> <i32 1, i32 2>
  %4 = shufflevector <2 x i32> %3, <2 x i32> poison, <8 x i32> <i32 0, i32 1, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>
  %5 = shufflevector <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 poison, i32 0, i32 poison, i32 0>, <8 x i32> %4, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 8, i32 5, i32 9, i32 7>
  %6 = getelementptr inbounds <8 x i32>, ptr %explicit_1, i64 21
  store <8 x i32> %5, ptr %6, align 32
  store i1 %B, ptr @G.10, align 1
  ret void
}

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
define void @shuffle_i128_ldst(ptr %p) #0 {
  %LGV = load i64, ptr @G.7, align 4
  %a = load <4 x i128>, ptr %p, align 64
  %res = shufflevector <4 x i128> %a, <4 x i128> poison, <4 x i32> <i32 0, i32 0, i32 3, i32 2>
  %C = icmp uge i64 4294967296, %LGV
  store <4 x i128> %res, ptr %p, align 64
  store i1 %C, ptr @G.8, align 1
  ret void
}

; Function Attrs: vscale_range(2,2)
define void @shuffle_i256_ldst(ptr %p) #0 {
  %a = load <4 x i256>, ptr %p, align 128
  %res = shufflevector <4 x i256> %a, <4 x i256> poison, <4 x i32> <i32 0, i32 0, i32 3, i32 2>
  %B = urem <4 x i256> %a, splat (i256 340282366920938463463374607431768211456)
  store <4 x i256> %res, ptr %p, align 128
  store <4 x i256> %B, ptr @G.3, align 128
  ret void
}

; Function Attrs: vscale_range(4,4)
define void @shuffle_3_input_vectors() #2 {
  %LGV = load <32 x i64>, ptr @G, align 256
  %1 = shufflevector <32 x i64> zeroinitializer, <32 x i64> splat (i64 1), <32 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 34, i32 35, i32 36, i32 37, i32 38, i32 39, i32 poison, i32 poison, i32 33, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>
  %2 = icmp slt <32 x i64> zeroinitializer, %1
  %3 = bitcast <32 x i1> %2 to i32
  %C = icmp sge <32 x i64> %1, %LGV
  %4 = trunc i32 %3 to i8
  store i8 %4, ptr null, align 1
  store <32 x i1> %C, ptr poison, align 4
  ret void
}

attributes #0 = { vscale_range(2,2) }
attributes #1 = { vscale_range(8,8) }
attributes #2 = { vscale_range(4,4) }
