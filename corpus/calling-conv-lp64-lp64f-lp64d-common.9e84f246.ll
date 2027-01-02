; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zfinx -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

%struct.large = type { i64, i64, i64, i64 }
%struct.small = type { i64, ptr }

@G = global i128 -170141183460469231731687303715884105728
@G.1 = global i32 -1
@G.2 = global i1 true

; Function Attrs: nounwind
define i64 @callee_i128_in_regs(i64 %a, i128 %b) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i128, ptr @G, align 4
  %C = icmp sle i128 %LGV, 170141183460469231731687303715884105727
  %b_trunc = trunc i128 %b to i64
  %1 = add i64 %a, %b_trunc
  store i1 %C, ptr %A, align 1
  ret i64 %1
}

; Function Attrs: nounwind
declare i64 @caller_i128_in_regs() #0

; Function Attrs: nounwind
define i32 @callee_many_scalars(i8 %a, i16 %b, i32 %c, i128 %d, i32 %e, i32 %f, i128 %g, i32 %h) #0 {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %LGV = load i32, ptr @G.1, align 4
  %a_ext = zext i8 %a to i32
  %b_ext = zext i16 %b to i32
  %1 = add i32 %a_ext, %b_ext
  %2 = add i32 %1, %c
  %3 = icmp eq i128 %d, %g
  %4 = zext i1 %3 to i32
  %5 = add i32 %4, %2
  %6 = add i32 %5, %e
  %7 = add i32 %6, %f
  %8 = add i32 %7, %h
  %B = shl i32 %2, %LGV
  store i32 %B, ptr %A, align 4
  ret i32 %8
}

; Function Attrs: nounwind
declare i32 @caller_many_scalars() #0

; Function Attrs: nounwind
declare i64 @callee_large_scalars(i256, i256) #0

; Function Attrs: nounwind
declare i64 @caller_large_scalars() #0

; Function Attrs: nounwind
declare i64 @callee_large_scalars_exhausted_regs(i64, i64, i64, i64, i64, i64, i64, i256, i64, i256) #0

; Function Attrs: nounwind
declare i64 @caller_large_scalars_exhausted_regs() #0

; Function Attrs: nounwind
declare i64 @caller_mixed_scalar_libcalls(i64) #0

; Function Attrs: nounwind
define i64 @callee_small_coerced_struct([2 x i64] %a.coerce) #0 {
  %1 = extractvalue [2 x i64] %a.coerce, 0
  %C = icmp sgt i64 %1, 9223372036854775807
  %2 = zext i1 %C to i64
  ret i64 %2
}

; Function Attrs: nounwind
declare i64 @caller_small_coerced_struct() #0

; Function Attrs: nounwind
declare i64 @callee_large_struct(ptr byval(%struct.large) align 8) #0

; Function Attrs: nounwind
declare i64 @caller_large_struct() #0

; Function Attrs: nounwind
declare i64 @callee_aligned_stack(i64, i64, i64, i64, i64, i128, i64, i64, i128, i64, [2 x i64]) #0

; Function Attrs: nounwind
declare void @caller_aligned_stack() #0

; Function Attrs: nounwind
declare i128 @callee_small_scalar_ret() #0

; Function Attrs: nounwind
declare i64 @caller_small_scalar_ret() #0

; Function Attrs: nounwind
declare %struct.small @callee_small_struct_ret() #0

; Function Attrs: nounwind
declare i64 @caller_small_struct_ret() #0

; Function Attrs: nounwind
define i256 @callee_large_scalar_ret() #0 {
  %LGV = load i1, ptr @G.2, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  ret i256 -123456789

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare void @caller_large_scalar_ret() #0

; Function Attrs: nounwind
declare void @callee_large_struct_ret(ptr noalias sret(%struct.large)) #0

; Function Attrs: nounwind
declare i64 @caller_large_struct_ret() #0

attributes #0 = { nounwind }
