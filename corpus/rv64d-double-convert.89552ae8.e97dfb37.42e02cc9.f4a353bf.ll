; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zve64d,+v,+zve32x,+zbs -O1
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
  %A1 = alloca i1, align 1
  store i1 poison, ptr %A1, align 1
  %C6 = icmp sge i128 -1, 18446744073709551616
  %A5 = alloca i1, align 1
  store i1 poison, ptr %A5, align 1
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %B = ashr i1 true, false
  %C4 = fcmp ult double %a, %a
  %LGV = load i32, ptr @G, align 4
  %1 = fptoui double %a to i32
  %B2 = srem i32 %LGV, -1
  store i1 %C6, ptr @G.1, align 1
  store i1 %B, ptr @G.7, align 1
  store i32 %B2, ptr %A, align 4
  store i1 %C4, ptr %A5, align 1
  store i1 %B, ptr %A1, align 1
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
