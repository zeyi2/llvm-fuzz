; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvl16384b,+zbs -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 18446744073709551616
@G.1 = global i1 false

define void @a(ptr %0, ptr %1) {
  %A = alloca ptr, align 8
  %L = load float, ptr %A, align 4
  %C = fcmp uno float %L, 1.000000e+00
  store ptr poison, ptr %A, align 8
  %LGV = load i128, ptr @G, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %0, ptr align 4 %1, i64 2048, i1 false)
  %G = getelementptr half, ptr %0, i128 %LGV
  store ptr %G, ptr %A, align 8
  store i1 %C, ptr @G.1, align 1
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #0

attributes #0 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
