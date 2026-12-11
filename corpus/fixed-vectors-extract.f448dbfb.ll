; isel-diff-config: -mtriple=riscv64 -target-abi=lp64d -verify-machineinstrs -mattr=+zvfh,+zfbfmin,+zvfbfmin,+d,+m -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 42
@G.1 = global i32 42
@G.2 = global i1 false
@G.3 = global <8 x i8> splat (i8 -1)

; Function Attrs: nounwind
declare i8 @extractelt_v16i8(<16 x i8>) #0

; Function Attrs: nounwind
declare i16 @extractelt_v8i16(<8 x i16>) #0

; Function Attrs: nounwind
declare i32 @extractelt_v4i32(<4 x i32>) #0

; Function Attrs: nounwind
declare i64 @extractelt_v2i64(<2 x i64>) #0

; Function Attrs: nounwind
declare bfloat @extractelt_v8bf16(<8 x bfloat>) #0

; Function Attrs: nounwind
declare half @extractelt_v8f16(<8 x half>) #0

; Function Attrs: nounwind
declare float @extractelt_v4f32(<4 x float>) #0

; Function Attrs: nounwind
declare double @extractelt_v2f64(<2 x double>) #0

; Function Attrs: nounwind
declare i8 @extractelt_v32i8(<32 x i8>) #0

; Function Attrs: nounwind
declare i16 @extractelt_v16i16(<16 x i16>) #0

; Function Attrs: nounwind
declare i32 @extractelt_v8i32(<8 x i32>) #0

; Function Attrs: nounwind
declare i64 @extractelt_v4i64(<4 x i64>) #0

; Function Attrs: nounwind
declare bfloat @extractelt_v16bf16(<16 x bfloat>) #0

; Function Attrs: nounwind
declare half @extractelt_v16f16(<16 x half>) #0

; Function Attrs: nounwind
declare float @extractelt_v8f32(<8 x float>) #0

; Function Attrs: nounwind
declare double @extractelt_v4f64(<4 x double>) #0

; Function Attrs: nounwind
define i64 @extractelt_v3i64(<3 x i64> %a) #0 {
  %LGV = load <8 x i8>, ptr @G.3, align 8
  %b = extractelement <3 x i64> %a, i32 2
  %B = srem <8 x i8> splat (i8 -128), %LGV
  store <8 x i8> %B, ptr poison, align 8
  ret i64 %b
}

; Function Attrs: nounwind
define i32 @extractelt_v32i32(<32 x i32> %a) #0 {
  %b = extractelement <32 x i32> %a, i32 31
  %C = icmp ugt i32 %b, 1
  store i1 %C, ptr poison, align 1
  ret i32 %b
}

; Function Attrs: nounwind
define i32 @extractelt_v64i32(<64 x i32> %a) #0 {
  %b = extractelement <64 x i32> %a, i32 63
  store i32 %b, ptr @G.1, align 4
  ret i32 %b
}

; Function Attrs: nounwind
declare i8 @extractelt_v16i8_idx(<16 x i8>, i32 zeroext) #0

; Function Attrs: nounwind
declare i16 @extractelt_v8i16_idx(<8 x i16>, i32 zeroext) #0

; Function Attrs: nounwind
declare i32 @extractelt_v4i32_idx(<4 x i32>, i32 zeroext) #0

; Function Attrs: nounwind
declare i64 @extractelt_v2i64_idx(<2 x i64>, i32 zeroext) #0

; Function Attrs: nounwind
declare bfloat @extractelt_v8bf16_idx(<8 x bfloat>, i32 zeroext) #0

; Function Attrs: nounwind
declare half @extractelt_v8f16_idx(<8 x half>, i32 zeroext) #0

; Function Attrs: nounwind
declare float @extractelt_v4f32_idx(<4 x float>, i32 zeroext) #0

; Function Attrs: nounwind
declare double @extractelt_v2f64_idx(<2 x double>, i32 zeroext) #0

; Function Attrs: nounwind
declare i8 @extractelt_v32i8_idx(<32 x i8>, i32 zeroext) #0

; Function Attrs: nounwind
declare i16 @extractelt_v16i16_idx(<16 x i16>, i32 zeroext) #0

; Function Attrs: nounwind
declare i32 @extractelt_v8i32_idx(<8 x i32>, i32 zeroext) #0

; Function Attrs: nounwind
declare i64 @extractelt_v4i64_idx(<4 x i64>, i32 zeroext) #0

; Function Attrs: nounwind
declare bfloat @extractelt_v16bf16_idx(<16 x bfloat>, i32 zeroext) #0

; Function Attrs: nounwind
declare half @extractelt_v16f16_idx(<16 x half>, i32 zeroext) #0

; Function Attrs: nounwind
declare float @extractelt_v8f32_idx(<8 x float>, i32 zeroext) #0

; Function Attrs: nounwind
define double @extractelt_v4f64_idx(<4 x double> %a, i32 zeroext %idx) #0 {
  %b = fadd <4 x double> %a, %a
  %C = icmp eq i8 127, 0
  %c = extractelement <4 x double> %b, i32 %idx
  store i1 %C, ptr @G.2, align 1
  ret double %c
}

; Function Attrs: nounwind
declare i64 @extractelt_v3i64_idx(<3 x i64>, i32 zeroext) #0

; Function Attrs: nounwind
declare i32 @extractelt_v32i32_idx(ptr, i32 zeroext) #0

; Function Attrs: nounwind
declare i32 @extractelt_v64i32_idx(<64 x i32>, i32 zeroext) #0

; Function Attrs: nounwind
declare void @store_extractelt_v16i8(<16 x i8>, ptr) #0

; Function Attrs: nounwind
declare void @store_extractelt_v8i16(<8 x i16>, ptr) #0

; Function Attrs: nounwind
define void @store_extractelt_v4i32(<4 x i32> %a, ptr %p) #0 {
  %B = add i8 42, 0
  %b = extractelement <4 x i32> %a, i32 2
  store i32 %b, ptr %p, align 4
  store i8 %B, ptr @G, align 1
  ret void
}

; Function Attrs: nounwind
declare void @store_extractelt_v2i64(<2 x i64>, ptr) #0

; Function Attrs: nounwind
declare void @store_extractelt_v2f64(<2 x double>, ptr) #0

declare i32 @extractelt_add_v4i32(<4 x i32>)

declare i32 @extractelt_sub_v4i32(<4 x i32>)

declare i32 @extractelt_mul_v4i32(<4 x i32>)

declare i32 @extractelt_sdiv_v4i32(<4 x i32>)

declare i32 @extractelt_udiv_v4i32(<4 x i32>)

declare float @extractelt_fadd_v4f32(<4 x float>)

declare float @extractelt_fsub_v4f32(<4 x float>)

declare float @extractelt_fmul_v4f32(<4 x float>)

declare float @extractelt_fdiv_v4f32(<4 x float>)

; Function Attrs: nounwind vscale_range(2,2)
define i32 @extractelt_v16i32_idx7_exact_vlen(<16 x i32> %a) #1 {
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %B = srem i64 0, -9223372036854775808
  %b = extractelement <16 x i32> %a, i32 7
  store i64 %B, ptr %A, align 4
  ret i32 %b
}

; Function Attrs: nounwind vscale_range(2,2)
declare i32 @extractelt_v16i32_idx15_exact_vlen(<16 x i32>) #1

attributes #0 = { nounwind }
attributes #1 = { nounwind vscale_range(2,2) }
