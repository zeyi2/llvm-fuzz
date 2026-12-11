; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+a -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global bfloat +qnan
@G.1 = global i128 0
@G.2 = global i1 true

; Function Attrs: nounwind
declare double @fadd_d(double, double) #0

; Function Attrs: nounwind
declare double @fsub_d(double, double) #0

; Function Attrs: nounwind
declare double @fmul_d(double, double) #0

; Function Attrs: nounwind
declare double @fdiv_d(double, double) #0

; Function Attrs: nounwind
declare double @fsqrt_d(double) #0

; Function Attrs: nounwind
declare double @fsgnj_d(double, double) #0

; Function Attrs: nounwind
declare i32 @fneg_d(double, double) #0

; Function Attrs: nounwind
define double @fsgnjn_d(double %a, double %b) #0 {
  %LGV = load i128, ptr @G.1, align 4
  %1 = fsub double -0.000000e+00, %b
  %C = icmp sgt i128 %LGV, 18446744073709551616
  %2 = call double @llvm.copysign.f64(double %a, double %1)
  store i1 %C, ptr @G.2, align 1
  ret double %2
}

; Function Attrs: nounwind
define double @fabs_d(double %a, double %b) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %1 = fadd double %a, %b
  %C = fcmp uno double %a, %1
  %2 = call double @llvm.fabs.f64(double %1)
  %3 = fadd double %2, %1
  store i1 %C, ptr %A, align 1
  ret double %3
}

; Function Attrs: nounwind
declare double @fmin_d(double, double) #0

; Function Attrs: nounwind
declare double @fmax_d(double, double) #0

; Function Attrs: nounwind
declare double @fmadd_d(double, double, double) #0

; Function Attrs: nounwind
declare double @fmsub_d(double, double, double) #0

; Function Attrs: nounwind
declare double @fmsub_d_fmul_fneg(double, double, double, double) #0

; Function Attrs: nounwind
declare double @fnmadd_d(double, double, double) #0

; Function Attrs: nounwind
define double @fnmadd_d_2(double %a, double %b, double %c) #0 {
  %b_ = fadd double 0.000000e+00, %b
  %c_ = fadd double 0.000000e+00, %c
  %negb = fsub double -0.000000e+00, %b_
  %negc = fsub double -0.000000e+00, %c_
  %1 = call double @llvm.fma.f64(double %a, double %negb, double %negc)
  %B = sdiv i64 1, 1
  store i64 %B, ptr poison, align 4
  ret double %1
}

; Function Attrs: nounwind
declare double @fnmadd_d_3(double, double, double) #0

; Function Attrs: nounwind
declare double @fnmadd_d_fmul_fneg(double, double, double, double) #0

; Function Attrs: nounwind
declare double @fnmadd_nsz(double, double, double) #0

; Function Attrs: nounwind
define double @fnmsub_d(double %a, double %b, double %c) #0 {
  %a_ = fadd double 0.000000e+00, %a
  %C = fcmp oeq double %b, %c
  %nega = fsub double -0.000000e+00, %a_
  %1 = call double @llvm.fma.f64(double %nega, double %b, double %c)
  store i1 %C, ptr poison, align 1
  ret double %1
}

; Function Attrs: nounwind
declare double @fnmsub_d_2(double, double, double) #0

; Function Attrs: nounwind
declare double @fmadd_d_contract(double, double, double) #0

; Function Attrs: nounwind
define double @fmsub_d_contract(double %a, double %b, double %c) #0 {
  %c_ = fadd double 0.000000e+00, %c
  %1 = fmul contract double %a, %b
  %B = fadd bfloat +inf, +qnan
  %2 = fsub contract double %1, %c_
  store bfloat %B, ptr @G, align 2
  ret double %2
}

; Function Attrs: nounwind
declare double @fnmadd_d_contract(double, double, double) #0

; Function Attrs: nounwind
declare double @fnmsub_d_contract(double, double, double) #0

; Function Attrs: nounwind
declare double @fsgnjx_f64(double, double) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.copysign.f64(double, double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.maxnum.f64(double, double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.minnum.f64(double, double) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
