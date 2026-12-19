; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+zdinx -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i8> splat (i8 42)
@G.1 = global i1 false

; Function Attrs: nounwind
declare void @lshr_4bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @shl_4bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @ashr_4bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @lshr_8bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @shl_8bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @ashr_8bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
define void @lshr_16bytes(ptr %src.ptr, ptr %byteOff.ptr, ptr %dst) #0 {
  %src = load i128, ptr %src.ptr, align 1
  %byteOff = load i128, ptr %byteOff.ptr, align 1
  %bitOff = shl i128 %byteOff, 3
  %res = lshr i128 %src, %bitOff
  store i128 %res, ptr %dst, align 1
  %C = icmp slt i1 false, true
  store i1 %C, ptr @G.1, align 1
  ret void
}

; Function Attrs: nounwind
declare void @lshr_16bytes_wordOff(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @shl_16bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @shl_16bytes_wordOff(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @ashr_16bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @ashr_16bytes_wordOff(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @lshr_32bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @lshr_32bytes_wordOff(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @lshr_32bytes_dwordOff(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @shl_32bytes(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @shl_32bytes_wordOff(ptr, ptr, ptr) #0

; Function Attrs: nounwind
declare void @shl_32bytes_dwordOff(ptr, ptr, ptr) #0

; Function Attrs: nounwind
define void @ashr_32bytes(ptr %src.ptr, ptr %byteOff.ptr, ptr %dst) #0 {
  %A = alloca ptr, align 8
  store ptr poison, ptr %A, align 8
  %src = load i256, ptr %src.ptr, align 1
  %byteOff = load i256, ptr %byteOff.ptr, align 1
  %bitOff = shl i256 %byteOff, 3
  %G = getelementptr i256, ptr %src.ptr, i256 %bitOff
  %res = ashr i256 %src, %bitOff
  store i256 %res, ptr %dst, align 1
  store ptr %G, ptr %A, align 8
  ret void
}

; Function Attrs: nounwind
declare void @ashr_32bytes_wordOff(ptr, ptr, ptr) #0

; Function Attrs: nounwind
define void @ashr_32bytes_dwordOff(ptr %src.ptr, ptr %dwordOff.ptr, ptr %dst) #0 {
  %src = load i256, ptr %src.ptr, align 1
  %dwordOff = load i256, ptr %dwordOff.ptr, align 1
  %bitOff = shl i256 %dwordOff, 6
  %res = ashr i256 %src, %bitOff
  store i256 %res, ptr %dst, align 1
  %G = getelementptr <8 x i8>, ptr %src.ptr, i256 %res
  store ptr %G, ptr poison, align 8
  ret void
}

attributes #0 = { nounwind }
