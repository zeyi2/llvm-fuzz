; isel-diff-config: -mtriple=riscv64 -mattr=+v,+zvl16384b -O1 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

define void @a(ptr %0, ptr %1) {
  %A = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A, align 16
  %B = mul <2 x i64> splat (i64 1), zeroinitializer
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %0, ptr align 4 %1, i64 2048, i1 false)
  store <2 x i64> %B, ptr %A, align 16
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #0

attributes #0 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
