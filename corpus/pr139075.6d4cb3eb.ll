; isel-diff-config: -mtriple=riscv64 -mattr=+v,+zvl16384b,+zvkb -O0 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 32767
@G.1 = global i1 false

define void @a(ptr %0, ptr %1) {
  %LGV = load i16, ptr @G, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %0, ptr align 4 %1, i64 2048, i1 false)
  %C = icmp sgt i16 %LGV, 256
  store i1 %C, ptr @G.1, align 1
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #0

attributes #0 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
