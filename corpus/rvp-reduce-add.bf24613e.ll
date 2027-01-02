; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+experimental-p,+m,+zbb,+zfinx -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true

declare i8 @reduce_add_v4i8(<4 x i8>)

define i8 @reduce_add_acc_v4i8(<4 x i8> %a, i8 %b) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i1, ptr @G, align 1
  %B = shl i1 false, %LGV
  %r = call i8 @llvm.vector.reduce.add.v4i8(<4 x i8> %a)
  %s = add i8 %r, %b
  store i1 %B, ptr %A, align 1
  ret i8 %s
}

declare i16 @reduce_add_v2i16(<2 x i16>)

declare i16 @reduce_add_acc_v2i16(<2 x i16>, i16)

declare i8 @reduce_add_v8i8(<8 x i8>)

define i8 @reduce_add_acc_v8i8(<8 x i8> %a, i8 %b) {
  %r = call i8 @llvm.vector.reduce.add.v8i8(<8 x i8> %a)
  %C = fcmp ult bfloat 1.000000e+00, 0.000000e+00
  %s = add i8 %r, %b
  store i1 %C, ptr poison, align 1
  ret i8 %s
}

declare i16 @reduce_add_v4i16(<4 x i16>)

declare i16 @reduce_add_acc_v4i16(<4 x i16>, i16)

declare i32 @reduce_add_v2i32(<2 x i32>)

declare i32 @reduce_add_acc_v2i32(<2 x i32>, i32)

declare zeroext i16 @reduce_add_v4i16_zeroext(<4 x i16>)

declare i16 @reduce_add_acc_v4i16_multiuse(<4 x i16>, i16, ptr)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.vector.reduce.add.v2i16(<2 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vector.reduce.add.v2i32(<2 x i32>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.vector.reduce.add.v4i16(<4 x i16>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.add.v4i8(<4 x i8>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.vector.reduce.add.v8i8(<8 x i8>) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
