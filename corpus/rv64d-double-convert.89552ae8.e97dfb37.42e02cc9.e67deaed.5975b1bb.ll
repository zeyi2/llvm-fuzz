; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+zve64d,+v,+zve32x,+c -O3 -code-model=medium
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
@G.9 = global ptr poison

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
  %A5 = alloca i1, align 1
  %L3 = load i16, ptr %A5, align 2
  %G = getelementptr ptr, ptr %A5, i16 %L3
  %L = load double, ptr %A5, align 8
  store i1 poison, ptr %A5, align 1
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %LGV = load i32, ptr @G, align 4
  %1 = fptoui double %a to i32
  %C1 = fcmp true double %a, %L
  %C4 = fcmp oeq double %a, %a
  %B2 = srem i32 %LGV, -1
  store i1 %C1, ptr @G.1, align 1
  store i1 %C4, ptr @G.7, align 1
  %C = fcmp uno double %a, %L
  store i32 %B2, ptr %A, align 4
  store i1 %C, ptr %G, align 1
  store ptr %A5, ptr @G.9, align 8
  ret i32 %1
}

; Function Attrs: nounwind
declare double @uitofp_aext_i32_to_f64(i32) #0

; Function Attrs: nounwind
declare double @uitofp_sext_i32_to_f64(i32 signext) #0

; Function Attrs: nounwind
declare double @uitofp_zext_i32_to_f64(i32 zeroext) #0

; Function Attrs: nounwind
declare double @sitofp_aext_i32_to_f64(i32) #0

; Function Attrs: nounwind
declare double @sitofp_sext_i32_to_f64(i32 signext) #0

; Function Attrs: nounwind
declare double @sitofp_zext_i32_to_f64(i32 zeroext) #0

attributes #0 = { nounwind }
