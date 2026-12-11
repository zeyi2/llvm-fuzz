; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+zhinx -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

%struct.large = type { i64, i64, i64, i64 }
%struct.small = type { i64, ptr }

@G = global i128 18446744073709551616
@G.1 = global i128 170141183460469231731687303715884105727
@G.2 = global i1 false
@G.3 = global i16 256
@G.4 = global i32 -1
@G.5 = global half 4.200000e+01
@G.6 = global i1 true
@G.7 = global i256 -1

; Function Attrs: nounwind
declare i64 @callee_i128_in_regs(i64, i128) #0

; Function Attrs: nounwind
declare i64 @caller_i128_in_regs() #0

; Function Attrs: nounwind
define i32 @callee_many_scalars(i8 %a, i16 %b, i32 %c, i128 %d, i32 %e, i32 %f, i128 %g, i32 %h) #0 {
  %a_ext = zext i8 %a to i32
  %b_ext = zext i16 %b to i32
  %1 = add i32 %a_ext, %b_ext
  %2 = add i32 %1, %c
  %3 = icmp eq i128 %d, %g
  %4 = zext i1 %3 to i32
  switch i32 %4, label %SW_D [
    i32 1929341807, label %SW_C
    i32 1402004193, label %SW_C1
  ]

BB:                                               ; preds = %SW_C1, %SW_D
  %5 = add i32 %4, %2
  %6 = add i32 %5, %e
  %7 = add i32 %6, %f
  %8 = add i32 %7, %h
  ret i32 %8

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  %LGV = load i32, ptr @G.4, align 4
  ret i32 %LGV

SW_C1:                                            ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare i32 @caller_many_scalars() #0

; Function Attrs: nounwind
define i64 @callee_large_scalars(i256 %a, i256 %b) #0 {
  %1 = icmp eq i256 %a, %b
  %2 = zext i1 %1 to i64
  %B = udiv i256 %a, 0
  store i256 %B, ptr @G.7, align 4
  ret i64 %2
}

; Function Attrs: nounwind
declare i64 @caller_large_scalars() #0

; Function Attrs: nounwind
declare i64 @callee_large_scalars_exhausted_regs(i64, i64, i64, i64, i64, i64, i64, i256, i64, i256) #0

; Function Attrs: nounwind
declare i64 @caller_large_scalars_exhausted_regs() #0

; Function Attrs: nounwind
declare i64 @caller_mixed_scalar_libcalls(i64) #0

; Function Attrs: nounwind
declare i64 @callee_small_coerced_struct([2 x i64]) #0

; Function Attrs: nounwind
define i64 @caller_small_coerced_struct() #0 {
  %LGV = load half, ptr @G.5, align 2
  %C = fcmp ole half %LGV, +qnan
  %1 = call i64 @callee_small_coerced_struct([2 x i64] [i64 1, i64 2])
  store i1 %C, ptr @G.6, align 1
  ret i64 %1
}

; Function Attrs: nounwind
declare i64 @callee_large_struct(ptr byval(%struct.large) align 8) #0

; Function Attrs: nounwind
declare i64 @caller_large_struct() #0

; Function Attrs: nounwind
define i64 @callee_aligned_stack(i64 %a, i64 %b, i64 %c, i64 %d, i64 %e, i128 %f, i64 %g, i64 %h, i128 %i, i64 %j, [2 x i64] %k) #0 {
  %f_trunc = trunc i128 %f to i64
  %1 = add i64 %f_trunc, %g
  %2 = add i64 %1, %h
  %C = icmp sgt i64 %f_trunc, 4294967296
  %3 = trunc i128 %i to i64
  %4 = add i64 %2, %3
  %5 = add i64 %4, %j
  %6 = extractvalue [2 x i64] %k, 0
  %7 = add i64 %5, %6
  store i1 %C, ptr poison, align 1
  ret i64 %7
}

; Function Attrs: nounwind
declare void @caller_aligned_stack() #0

; Function Attrs: nounwind
define i128 @callee_small_scalar_ret() #0 {
  %LGV1 = load i128, ptr @G.1, align 4
  %LGV = load i128, ptr @G, align 4
  %C = icmp ugt i128 %LGV, %LGV1
  store i1 %C, ptr @G.2, align 1
  ret i128 -1
}

; Function Attrs: nounwind
declare i64 @caller_small_scalar_ret() #0

; Function Attrs: nounwind
declare %struct.small @callee_small_struct_ret() #0

; Function Attrs: nounwind
define i64 @caller_small_struct_ret() #0 {
  %LGV = load i16, ptr @G.3, align 2
  %1 = call %struct.small @callee_small_struct_ret()
  %2 = extractvalue %struct.small %1, 0
  %B = add i16 0, %LGV
  %3 = extractvalue %struct.small %1, 1
  %4 = ptrtoint ptr %3 to i64
  %5 = add i64 %2, %4
  store i16 %B, ptr %3, align 2
  ret i64 %5
}

; Function Attrs: nounwind
declare i256 @callee_large_scalar_ret() #0

; Function Attrs: nounwind
declare void @caller_large_scalar_ret() #0

; Function Attrs: nounwind
declare void @callee_large_struct_ret(ptr noalias sret(%struct.large)) #0

; Function Attrs: nounwind
declare i64 @caller_large_struct_ret() #0

attributes #0 = { nounwind }
