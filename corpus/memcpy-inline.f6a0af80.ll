; isel-diff-config: -mtriple=riscv32 -O0 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i8 0
@G.2 = global i16 256

; Function Attrs: nounwind
declare void @unaligned_memcpy0(ptr captures(none), ptr) #0

; Function Attrs: nounwind
define void @unaligned_memcpy1(ptr captures(none) %dest, ptr %src) #0 {
entry:
  %A = alloca ptr, align 8
  store ptr poison, ptr %A, align 8
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr %dest, ptr %src, i64 1, i1 false)
  %G = getelementptr <8 x i8>, ptr %src, i16 256
  store ptr %G, ptr %A, align 8
  ret void
}

; Function Attrs: nounwind
declare void @unaligned_memcpy2(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy3(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy4(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy7(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy8(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy15(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy16(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy31(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy0(ptr captures(none), ptr) #0

; Function Attrs: nounwind
define void @aligned_memcpy1(ptr captures(none) %dest, ptr %src) #0 {
entry:
  %B = srem i16 0, -1
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr align 8 %dest, ptr align 8 %src, i64 1, i1 false)
  store i16 %B, ptr @G.2, align 2
  ret void
}

; Function Attrs: nounwind
declare void @aligned_memcpy2(ptr captures(none), ptr) #0

; Function Attrs: nounwind
define void @aligned_memcpy3(ptr captures(none) %dest, ptr %src) #0 {
entry:
  %LGV = load i64, ptr @G, align 4
  %G = getelementptr i64, ptr %dest, i8 0
  %B = or i64 %LGV, 0
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr align 8 %G, ptr align 8 %src, i64 %B, i1 false)
  ret void
}

; Function Attrs: nounwind
declare void @aligned_memcpy4(ptr captures(none), ptr) #0

; Function Attrs: nounwind
define void @aligned_memcpy7(ptr captures(none) %dest, ptr %src) #0 {
entry:
  %G = getelementptr i16, ptr %dest, i16 -1
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr align 8 %dest, ptr align 8 %G, i64 7, i1 false)
  ret void
}

; Function Attrs: nounwind
declare void @aligned_memcpy8(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy15(ptr captures(none), ptr) #0

; Function Attrs: nounwind
define void @aligned_memcpy16(ptr captures(none) %dest, ptr %src) #0 {
entry:
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr align 8 %dest, ptr align 8 %src, i64 16, i1 false)
  %B = ashr i8 16, 0
  store i8 %B, ptr @G.1, align 1
  ret void
}

; Function Attrs: nounwind
declare void @aligned_memcpy31(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @memcpy16_align4(ptr captures(none), ptr captures(none)) #0

declare i32 @memcpy11_align8(ptr captures(none), ptr)

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.inline.p0.p0.i32(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i32, i1 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.inline.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
