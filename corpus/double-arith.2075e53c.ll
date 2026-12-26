; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+v -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <2 x i64> zeroinitializer
@G.1 = global <2 x i1> splat (i1 true)
@G.2 = global i8 0
@G.3 = global i1 false
@G.4 = global double 0.000000e+00
@G.5 = global double +qnan
@G.6 = global double 0.000000e+00

; Function Attrs: nounwind
declare double @fadd_d(double, double) #0

; Function Attrs: nounwind
declare double @fsub_d(double, double) #0

; Function Attrs: nounwind
define double @fmul_d(double %a, double %b) #0 {
  %LGV = load <2 x i64>, ptr @G, align 16
  %1 = fmul double %a, %b
  %C = icmp sgt <2 x i64> %LGV, splat (i64 4294967296)
  store <2 x i1> %C, ptr @G.1, align 1
  ret double %1
}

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
  %LGV2 = load double, ptr @G.6, align 8
  %1 = fsub double -0.000000e+00, %b
  %C3 = fcmp ugt double %b, %LGV2
  %2 = call double @llvm.copysign.f64(double %a, double %1)
  store i1 %C3, ptr @G.3, align 1
  ret double %2
}

; Function Attrs: nounwind
declare double @fabs_d(double, double) #0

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
  %LGV = load double, ptr @G.4, align 8
  %b_ = fadd double 0.000000e+00, %b
  %c_ = fadd double 0.000000e+00, %c
  %negb = fsub double -0.000000e+00, %b_
  %negc = fsub double -0.000000e+00, %c_
  %B = fdiv double %c_, %LGV
  %1 = call double @llvm.fma.f64(double %a, double %negb, double %negc)
  store double %B, ptr @G.4, align 8
  ret double %1
}

; Function Attrs: nounwind
declare double @fnmadd_d_3(double, double, double) #0

; Function Attrs: nounwind
declare double @fnmadd_d_fmul_fneg(double, double, double, double) #0

; Function Attrs: nounwind
declare double @fnmadd_nsz(double, double, double) #0

; Function Attrs: nounwind
declare double @fnmsub_d(double, double, double) #0

; Function Attrs: nounwind
declare double @fnmsub_d_2(double, double, double) #0

; Function Attrs: nounwind
define double @fmadd_d_contract(double %a, double %b, double %c) #0 {
  %LGV = load double, ptr @G.5, align 8
  %1 = fmul contract double %a, %b
  %2 = fadd contract double %1, %c
  %C = fcmp true double %a, %LGV
  store i1 %C, ptr @G.3, align 1
  ret double %2
}

; Function Attrs: nounwind
declare double @fmsub_d_contract(double, double, double) #0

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
