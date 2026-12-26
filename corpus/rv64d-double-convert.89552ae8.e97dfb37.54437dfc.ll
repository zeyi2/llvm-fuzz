; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zve64d,+m,+zcb -O2 -code-model=medium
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
@G.8 = global double f0x7FEFFFFFFFFFFFFF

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
  %LGV1 = load double, ptr @G.8, align 8
  %LGV = load i32, ptr @G, align 4
  %C = icmp ugt i32 %LGV, 1
  %1 = fptoui double %a to i32
  store i1 %C, ptr @G.1, align 1
  %C2 = fcmp une double %a, %LGV1
  store i1 %C2, ptr @G.7, align 1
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
