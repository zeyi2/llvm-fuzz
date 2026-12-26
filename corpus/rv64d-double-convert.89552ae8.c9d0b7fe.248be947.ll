; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zicond -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 0
@G.1 = global i1 false
@G.2 = global <8 x i8> zeroinitializer
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global <8 x i8> splat (i8 -128)
@G.5 = global i128 42
@G.6 = global i128 18446744073709551616
@G.7 = global <8 x i8> splat (i8 1)
@G.8 = global <8 x i8> zeroinitializer
@G.9 = global <8 x i1> zeroinitializer
@G.10 = global i1 true

; Function Attrs: nounwind
declare i32 @aext_fptosi(double) #0

; Function Attrs: nounwind
declare signext i32 @sext_fptosi(double) #0

; Function Attrs: nounwind
declare zeroext i32 @zext_fptosi(double) #0

; Function Attrs: nounwind
define i32 @aext_fptoui(double %a) #0 {
  %LGV7 = load <8 x i8>, ptr @G.8, align 8
  %LGV3 = load i128, ptr @G.6, align 4
  %LGV2 = load i128, ptr @G.5, align 4
  %C6 = fcmp oeq double %a, +inf
  %LGV = load <8 x i8>, ptr @G.2, align 8
  %C1 = icmp ugt <8 x i8> %LGV, splat (i8 -1)
  %C5 = icmp slt i128 %LGV2, -1
  %C9 = icmp eq <8 x i8> %LGV7, splat (i8 -128)
  %C = icmp slt i128 18446744073709551616, %LGV2
  %1 = fptoui double %a to i32
  %B = shl i128 %LGV3, %LGV2
  store <8 x i1> %C1, ptr @G.3, align 1
  store i1 %C, ptr poison, align 1
  store i128 %B, ptr poison, align 4
  store i1 %C5, ptr poison, align 1
  store i1 %C6, ptr @G.1, align 1
  store <8 x i1> %C9, ptr @G.9, align 1
  ret i32 %1
}

; Function Attrs: nounwind
declare signext i32 @sext_fptoui(double) #0

; Function Attrs: nounwind
define zeroext i32 @zext_fptoui(double %a) #0 {
  %B = srem <8 x i8> splat (i8 16), splat (i8 16)
  %1 = fptoui double %a to i32
  store <8 x i8> %B, ptr @G.4, align 8
  %LGV = load i32, ptr @G, align 4
  %C = icmp ugt i32 %LGV, 1
  store i1 %C, ptr @G.1, align 1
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
  %1 = sitofp i32 %a to double
  %C = icmp sgt i32 %a, %a
  %B = or <8 x i8> zeroinitializer, splat (i8 1)
  store i1 %C, ptr @G.1, align 1
  %C1 = icmp uge i32 %a, %a
  store <8 x i8> %B, ptr @G.7, align 8
  store i1 %C1, ptr @G.10, align 1
  ret double %1
}

; Function Attrs: nounwind
declare double @sitofp_sext_i32_to_f64(i32 signext) #0

; Function Attrs: nounwind
declare double @sitofp_zext_i32_to_f64(i32 zeroext) #0

attributes #0 = { nounwind }
