; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+a,+zicsr,+f -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 0
@G.1 = global i1 false
@G.2 = global <8 x i8> zeroinitializer
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global <8 x i8> splat (i8 -128)
@G.5 = global i128 42
@G.6 = global i128 18446744073709551616
@G.7 = global double 1.000000e+00
@G.8 = global i1 false
@G.9 = global i32 1
@G.10 = global i8 1

; Function Attrs: nounwind
declare i32 @aext_fptosi(double) #0

; Function Attrs: nounwind
declare signext i32 @sext_fptosi(double) #0

; Function Attrs: nounwind
declare zeroext i32 @zext_fptosi(double) #0

; Function Attrs: nounwind
declare i32 @aext_fptoui(double) #0

; Function Attrs: nounwind
declare signext i32 @sext_fptoui(double) #0

; Function Attrs: nounwind
define zeroext i32 @zext_fptoui(double %a) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV10 = load i8, ptr @G.10, align 1
  %LGV = load i32, ptr @G, align 4
  %B8 = and i32 1, %LGV
  %C = icmp ugt i32 %LGV, 1
  %1 = fptoui double %a to i32
  %B4 = shl i32 %LGV, %LGV
  store i1 %C, ptr @G.1, align 1
  %B = srem <8 x i8> splat (i8 16), splat (i8 16)
  %C11 = icmp sge i8 42, %LGV10
  %B2 = shl i1 %C, %C
  store <8 x i8> %B, ptr @G.4, align 8
  %C5 = fcmp ult double %a, 0.000000e+00
  %B7 = fsub double %a, 4.940660e-324
  store i1 %C5, ptr @G.8, align 1
  store i32 %B4, ptr @G, align 4
  store i1 %B2, ptr @G.8, align 1
  store double %B7, ptr @G.7, align 8
  store i32 %B8, ptr @G.9, align 4
  store i1 %C11, ptr %A, align 1
  ret i32 %1
}

; Function Attrs: nounwind
declare double @uitofp_aext_i32_to_f64(i32) #0

; Function Attrs: nounwind
declare double @uitofp_sext_i32_to_f64(i32 signext) #0

; Function Attrs: nounwind
declare double @uitofp_zext_i32_to_f64(i32 zeroext) #0

; Function Attrs: nounwind
define double @sitofp_aext_i32_to_f64(i32 %a) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %1 = sitofp i32 %a to double
  %C = fcmp oeq double %1, %1
  %C1 = icmp ult i32 %a, 0
  store i1 %C1, ptr @G.1, align 1
  store i1 %C, ptr %A, align 1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F
  ret double %1

T:                                                ; preds = %0
  %LGV = load double, ptr @G.7, align 8
  ret double %LGV

F:                                                ; preds = %0
  %LGV2 = load i32, ptr @G.9, align 4
  %C3 = icmp sle i32 %a, %LGV2
  store i1 %C3, ptr @G.1, align 1
  br label %BB
}

; Function Attrs: nounwind
declare double @sitofp_sext_i32_to_f64(i32 signext) #0

; Function Attrs: nounwind
declare double @sitofp_zext_i32_to_f64(i32 zeroext) #0

attributes #0 = { nounwind }
