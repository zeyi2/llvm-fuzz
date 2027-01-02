; isel-diff-config: -mtriple=riscv64 -target-abi=lp64d -verify-machineinstrs -mattr=+v,+zicsr -O2 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <1 x i8> splat (i8 42)
@G.1 = global <8 x i8> splat (i8 42)
@G.2 = global <8 x i1> splat (i1 true)
@G.3 = global <8 x i8> zeroinitializer

; Function Attrs: nounwind
define i1 @extractelt_v1i1(ptr %x, i64 %idx) #0 {
  %A = alloca <1 x i1>, align 1
  store <1 x i1> poison, ptr %A, align 1
  %LGV = load <1 x i8>, ptr @G, align 1
  %a = load <1 x i8>, ptr %x, align 1
  %C = icmp uge <1 x i8> %a, %LGV
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %c = extractelement <1 x i1> %b, i64 %idx
  store <1 x i1> %C, ptr %A, align 1
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v2i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v4i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v8i1(ptr %x, i64 %idx) #0 {
  %LGV = load <8 x i8>, ptr @G.3, align 8
  %a = load <8 x i8>, ptr %x, align 8
  %C = icmp ne <8 x i8> %LGV, %a
  %c = extractelement <8 x i1> %C, i64 %idx
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v16i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v32i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v128i1(ptr %x, i64 %idx) #0 {
  %A = alloca ptr, align 8
  store ptr poison, ptr %A, align 8
  %a = load <128 x i8>, ptr %x, align 128
  %b = icmp eq <128 x i8> %a, zeroinitializer
  %c = extractelement <128 x i1> %b, i64 %idx
  %G = getelementptr bfloat, ptr %x, i1 %c
  store ptr %G, ptr %A, align 8
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v256i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v1i1_idx0(ptr %x) #0 {
  %LGV = load <8 x i8>, ptr @G.1, align 8
  %a = load <1 x i8>, ptr %x, align 1
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %c = extractelement <1 x i1> %b, i64 0
  %C = icmp ule <8 x i8> %LGV, splat (i8 -1)
  store <8 x i1> %C, ptr @G.2, align 1
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v2i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v4i1_idx0(ptr) #0

; Function Attrs: nounwind
define i1 @extractelt_v8i1_idx0(ptr %x) #0 {
  %A = alloca ptr, align 8
  store ptr poison, ptr %A, align 8
  %a = load <8 x i8>, ptr %x, align 8
  %b = icmp eq <8 x i8> %a, zeroinitializer
  %c = extractelement <8 x i1> %b, i64 0
  %G = getelementptr <4 x i32>, ptr %x, i1 true
  store ptr %G, ptr %A, align 8
  ret i1 %c
}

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
