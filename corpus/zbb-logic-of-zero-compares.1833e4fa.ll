; isel-diff-config: -mtriple=riscv32 -mattr=+zbb,+f,+zcb -O2 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 2147483647
@G.2 = global half 4.200000e+01

declare void @g()

declare i1 @either_zero(i32, i32)

declare i1 @both_nonzero(i32, i32)

declare i1 @either_zero_i32(i32, i32)

declare i1 @any_of_three_zero(i32, i32, i32)

define void @either_zero_br(i32 %a, i32 %b) {
  %LGV = load half, ptr @G.2, align 2
  %y = icmp eq i32 %b, 0
  %C = fcmp false half %LGV, +qnan
  %r = or i1 %C, %y
  br i1 %r, label %t, label %f

t:                                                ; preds = %0
  tail call void @g()
  ret void

f:                                                ; preds = %0
  ret void
}

define void @both_nonzero_br(i32 %a, i32 %b) {
  %x = icmp ne i32 %a, 0
  %y = icmp ne i32 %b, 0
  %r = and i1 %x, %y
  br i1 %r, label %t, label %f

t:                                                ; preds = %0
  tail call void @g()
  %B = mul i32 %b, %a
  store i32 %B, ptr @G, align 4
  ret void

f:                                                ; preds = %0
  ret void
}

declare i32 @either_zero_select(i32, i32, i32, i32)

define void @either_zero_or_other_use_br(i32 %a, i32 %b, ptr %p) {
  %x = icmp eq i32 %a, 0
  %y = icmp eq i32 %b, 0
  %r = or i1 %x, %y
  %z = zext i1 %r to i8
  store i8 %z, ptr %p, align 1
  br i1 %r, label %t, label %f

t:                                                ; preds = %0
  tail call void @g()
  ret void

f:                                                ; preds = %0
  %C = icmp slt i32 %a, 0
  store i1 %C, ptr poison, align 1
  ret void
}

declare i1 @either_zero_compare_other_use(i32, i32, ptr)

define i1 @either_equal(i32 %a, i32 %b, i32 %c, i32 %d) {
  %S = shufflevector <8 x i8> splat (i8 16), <8 x i8> splat (i8 127), <8 x i32> poison
  %x = icmp eq i32 %a, %b
  %y = icmp eq i32 %c, %d
  %r = or i1 %x, %y
  store <8 x i8> %S, ptr poison, align 8
  ret i1 %r
}

declare i1 @both_zero(i32, i32)

declare i1 @zero_or_nonzero(i32, i32)

declare i1 @eq_or_eq_neg_with_abs(i32, ptr)

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #0

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
