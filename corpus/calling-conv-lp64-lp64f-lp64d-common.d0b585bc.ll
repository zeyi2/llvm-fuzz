; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+d -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

%struct.large = type { i64, i64, i64, i64 }
%struct.small = type { i64, ptr }

@G = global i32 42
@G.1 = global i8 127
@G.2 = global i128 0
@G.3 = global i128 -170141183460469231731687303715884105728

; Function Attrs: nounwind
declare i64 @callee_i128_in_regs(i64, i128) #0

; Function Attrs: nounwind
declare i64 @caller_i128_in_regs() #0

; Function Attrs: nounwind
declare i32 @callee_many_scalars(i8, i16, i32, i128, i32, i32, i128, i32) #0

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
declare i64 @callee_small_coerced_struct([2 x i64]) #0

; Function Attrs: nounwind
declare i64 @caller_small_coerced_struct() #0

; Function Attrs: nounwind
declare i64 @callee_large_struct(ptr byval(%struct.large) align 8) #0

; Function Attrs: nounwind
declare i64 @caller_large_struct() #0

; Function Attrs: nounwind
declare i64 @callee_aligned_stack(i64, i64, i64, i64, i64, i128, i64, i64, i128, i64, [2 x i64]) #0

; Function Attrs: nounwind
define void @caller_aligned_stack() #0 {
  %B = xor i8 -128, -1
  %1 = call i64 @callee_aligned_stack(i64 1, i64 2, i64 3, i64 4, i64 5, i128 6, i64 7, i64 8, i128 9, i64 10, [2 x i64] [i64 11, i64 12])
  store i8 %B, ptr @G.1, align 1
  ret void
}

; Function Attrs: nounwind
declare i128 @callee_small_scalar_ret() #0

; Function Attrs: nounwind
declare i64 @caller_small_scalar_ret() #0

; Function Attrs: nounwind
define %struct.small @callee_small_struct_ret() #0 {
  %C = fcmp une half 1.000000e+00, 0.000000e+00
  store i1 %C, ptr poison, align 1
  ret %struct.small { i64 1, ptr null }
}

; Function Attrs: nounwind
define i64 @caller_small_struct_ret() #0 {
  %1 = call %struct.small @callee_small_struct_ret()
  %2 = extractvalue %struct.small %1, 0
  %I = insertvalue %struct.small %1, i64 0, 0
  %3 = extractvalue %struct.small %I, 1
  %4 = ptrtoint ptr %3 to i64
  %5 = add i64 %2, %4
  ret i64 %5
}

; Function Attrs: nounwind
define i256 @callee_large_scalar_ret() #0 {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %LGV = load i32, ptr @G, align 4
  %B = and i32 %LGV, 0
  store i32 %B, ptr %A, align 4
  ret i256 -123456789
}

; Function Attrs: nounwind
declare void @caller_large_scalar_ret() #0

; Function Attrs: nounwind
declare void @callee_large_struct_ret(ptr noalias sret(%struct.large)) #0

; Function Attrs: nounwind
define i64 @caller_large_struct_ret() #0 {
  %LGV1 = load i128, ptr @G.3, align 4
  %LGV = load i128, ptr @G.2, align 4
  %C = icmp sle i128 %LGV, %LGV1
  %1 = alloca %struct.large, align 8
  call void @callee_large_struct_ret(ptr sret(%struct.large) %1)
  %2 = load i64, ptr %1, align 4
  %3 = getelementptr inbounds %struct.large, ptr %1, i64 0, i32 3
  %4 = load i64, ptr %3, align 4
  %5 = add i64 %2, %4
  store i1 %C, ptr %1, align 1
  ret i64 %5
}

attributes #0 = { nounwind }
