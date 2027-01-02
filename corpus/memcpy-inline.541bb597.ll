; isel-diff-config: -mtriple=riscv32 -mattr=+v,+unaligned-scalar-mem -O2 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 1
@G.1 = global i16 32767
@G.2 = global ptr poison

; Function Attrs: nounwind
declare void @unaligned_memcpy1(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy2(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy3(ptr captures(none), ptr) #0

; Function Attrs: nounwind
define void @unaligned_memcpy4(ptr captures(none) %dest, ptr %src) #0 {
entry:
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i128, ptr @G, align 4
  %C = icmp ule i128 %LGV, 170141183460469231731687303715884105727
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr %dest, ptr %src, i64 4, i1 false)
  store i1 %C, ptr %A, align 1
  ret void
}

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
declare void @unaligned_memcpy32(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy64(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy96(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy128(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy196(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @unaligned_memcpy256(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy2(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy3(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy4(ptr captures(none), ptr) #0

; Function Attrs: nounwind
define void @aligned_memcpy7(ptr captures(none) %dest, ptr %src) #0 {
entry:
  %LGV = load i16, ptr @G.1, align 2
  %G = getelementptr ptr, ptr %dest, i16 %LGV
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr align 8 %dest, ptr align 8 %src, i64 7, i1 false)
  store ptr %G, ptr @G.2, align 8
  ret void
}

; Function Attrs: nounwind
define void @aligned_memcpy8(ptr captures(none) %dest, ptr %src) #0 {
entry:
  %G = getelementptr ptr, ptr %dest, i32 65536
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr align 8 %dest, ptr align 8 %src, i64 8, i1 false)
  store ptr %G, ptr @G.2, align 8
  ret void
}

; Function Attrs: nounwind
define void @aligned_memcpy15(ptr captures(none) %dest, ptr %src) #0 {
entry:
  %G = getelementptr ptr, ptr %dest, i16 0
  tail call void @llvm.memcpy.inline.p0.p0.i64(ptr align 8 %dest, ptr align 8 %src, i64 15, i1 false)
  store ptr %G, ptr poison, align 8
  ret void
}

; Function Attrs: nounwind
declare void @aligned_memcpy16(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy31(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy32(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy64(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy96(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy128(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy196(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @aligned_memcpy256(ptr captures(none), ptr) #0

; Function Attrs: nounwind
declare void @memcpy16_align4(ptr captures(none), ptr captures(none)) #0

define i32 @memcpy11_align8(ptr captures(none) %dest, ptr %src) {
entry:
  %G = getelementptr i32, ptr %dest, i32 2147483647
  call void @llvm.memcpy.inline.p0.p0.i32(ptr align 8 %dest, ptr align 8 %G, i32 11, i1 false)
  ret i32 0
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.inline.p0.p0.i32(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i32, i1 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.inline.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
