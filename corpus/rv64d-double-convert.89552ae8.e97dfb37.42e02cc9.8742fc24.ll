; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zve64d,+zve32x -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 0
@G.1 = global i1 false
@G.2 = global <8 x i8> zeroinitializer
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global double +qnan
@G.5 = global <4 x float> splat (float 1.000000e+00)
@G.6 = global <4 x float> splat (float 4.200000e+01)
@G.7 = global i1 true
@G.8 = global double 4.940660e-324
@G.9 = global double 4.940660e-324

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
  %A6 = alloca i1, align 1
  store i1 poison, ptr %A6, align 1
  %C6 = icmp sge i128 -1, 18446744073709551616
  %A5 = alloca i1, align 1
  %L = load double, ptr %A5, align 8
  store i1 poison, ptr %A5, align 1
  %A = alloca i32, align 4
  %C = fcmp ogt double %L, 0.000000e+00
  %C5 = fcmp ole double %a, %L
  store i32 poison, ptr %A, align 4
  %C4 = fcmp ult double %a, %a
  store i1 %C5, ptr %A6, align 1
  br label %BB

BB:                                               ; preds = %0
  %LGV = load i32, ptr @G, align 4
  %1 = fptoui double %a to i32
  %B2 = srem i32 %LGV, -1
  store i1 %C6, ptr @G.1, align 1
  %B = lshr i32 %1, %B2
  %B1 = fadd double %a, %L
  store i1 %C, ptr @G.7, align 1
  store i32 %B2, ptr %A, align 4
  store i1 %C4, ptr %A5, align 1
  store double %B1, ptr @G.9, align 8
  ret i32 %B
}

; Function Attrs: nounwind
declare double @uitofp_aext_i32_to_f64(i32) #0

; Function Attrs: nounwind
declare double @uitofp_sext_i32_to_f64(i32 signext) #0

; Function Attrs: nounwind
declare double @uitofp_zext_i32_to_f64(i32 zeroext) #0

; Function Attrs: nounwind
define double @sitofp_aext_i32_to_f64(i32 %a) #0 {
  %C4 = icmp eq i32 %a, 0
  %LGV1 = load double, ptr @G.8, align 8
  %LGV = load <4 x float>, ptr @G.5, align 16
  %B = fsub <4 x float> splat (float f0x7F7FFFFF), %LGV
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %1 = sitofp i32 %a to double
  %C2 = fcmp oge double %LGV1, %1
  %C = icmp ule i32 %a, %a
  store <4 x float> %B, ptr @G.6, align 16
  store i1 %C4, ptr @G.7, align 1
  br i1 %C2, label %T, label %F

BB:                                               ; preds = %F, %T
  store i1 %C, ptr @G.1, align 1
  ret double %1

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  %C1 = icmp uge i32 %a, %a
  %B5 = xor i32 %a, %a
  %C7 = fcmp uno <4 x float> %LGV, splat (float 1.401300e-45)
  store i32 %B5, ptr %A, align 4
  store <4 x i1> %C7, ptr %A, align 1
  store i1 %C1, ptr %A, align 1
  br label %BB
}

; Function Attrs: nounwind
declare double @sitofp_sext_i32_to_f64(i32 signext) #0

; Function Attrs: nounwind
declare double @sitofp_zext_i32_to_f64(i32 zeroext) #0

attributes #0 = { nounwind }
