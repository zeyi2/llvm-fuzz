; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

; Function Attrs: nounwind
declare i1 @extractelt_nxv1i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv2i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv4i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv8i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv16i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_nxv32i1(ptr %x, i64 %idx) #0 {
  %a = load <vscale x 32 x i8>, ptr %x, align 32
  %C = icmp sle <vscale x 32 x i8> %a, %a
  %c = extractelement <vscale x 32 x i1> %C, i64 %idx
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_nxv64i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv128i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv1i1_idx0(ptr) #0

; Function Attrs: nounwind
define i1 @extractelt_nxv2i1_idx0(ptr %x) #0 {
  %A = alloca <8 x i1>, align 1
  store <8 x i1> poison, ptr %A, align 1
  %a = load <vscale x 2 x i8>, ptr %x, align 2
  %b = icmp eq <vscale x 2 x i8> %a, zeroinitializer
  %c = extractelement <vscale x 2 x i1> %b, i64 0
  %C = icmp eq <8 x i8> splat (i8 127), splat (i8 42)
  store <8 x i1> %C, ptr %A, align 1
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_nxv4i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv8i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv16i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv32i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_nxv64i1_idx0(ptr) #0

attributes #0 = { nounwind }
