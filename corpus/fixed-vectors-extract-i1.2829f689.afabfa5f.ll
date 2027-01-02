; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32d -verify-machineinstrs -mattr=+v,+zbkb -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global <1 x i8> splat (i8 16)
@G.2 = global float +inf
@G.3 = global <4 x float> zeroinitializer
@G.4 = global i64 42

; Function Attrs: nounwind
define i1 @extractelt_v1i1(ptr %x, i64 %idx) #0 {
  %a = load <1 x i8>, ptr %x, align 1
  %B1 = frem float +inf, +inf
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %c = extractelement <1 x i1> %b, i64 %idx
  %B = add <1 x i8> %a, splat (i8 16)
  store <1 x i8> %B, ptr @G.1, align 1
  store float %B1, ptr @G.2, align 4
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v2i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v4i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v8i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v16i1(ptr %x, i64 %idx) #0 {
  %A = alloca i64, align 8
  %L2 = load <4 x float>, ptr %A, align 16
  %L = load <4 x float>, ptr %A, align 16
  %C3 = fcmp une <4 x float> %L, %L2
  store i64 poison, ptr %A, align 4
  %LGV = load i64, ptr @G.4, align 4
  %a = load <16 x i8>, ptr %x, align 16
  %b = icmp eq <16 x i8> %a, zeroinitializer
  %G = getelementptr <4 x float>, ptr %x, i1 true
  %c = extractelement <16 x i1> %b, i64 %idx
  %C = icmp ule i64 %idx, -9223372036854775808
  store i1 %C, ptr %G, align 1
  %B = add i64 %idx, %LGV
  store i64 %B, ptr %A, align 4
  store <4 x i1> %C3, ptr %G, align 1
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v32i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v128i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v256i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v1i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v2i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v4i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v8i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v16i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v32i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v128i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v256i1_idx0(ptr) #0

attributes #0 = { nounwind }
