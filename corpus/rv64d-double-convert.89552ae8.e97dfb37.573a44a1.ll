; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zve64d,+zba,+zcb -O3 -code-model=medium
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
@G.8 = global <2 x i64> splat (i64 4294967296)

; Function Attrs: nounwind
declare i32 @aext_fptosi(double) #0

; Function Attrs: nounwind
declare signext i32 @sext_fptosi(double) #0

; Function Attrs: nounwind
declare zeroext i32 @zext_fptosi(double) #0

; Function Attrs: nounwind
define i32 @aext_fptoui(double %a) #0 {
  %C3 = icmp slt i64 0, 0
  %B = fadd double %a, %a
  %A = alloca i1, align 1
  %C2 = fcmp ord double %B, %B
  store i1 poison, ptr %A, align 1
  %LGV = load <8 x i8>, ptr @G.2, align 8
  %1 = fptoui double %a to i32
  %C1 = icmp ne i64 9223372036854775807, -1
  %C = icmp ult <8 x i8> zeroinitializer, %LGV
  store <8 x i1> %C, ptr @G.3, align 1
  store i1 %C1, ptr %A, align 1
  store double %B, ptr @G.4, align 8
  store i1 %C2, ptr @G.1, align 1
  store i1 %C3, ptr %A, align 1
  ret i32 %1
}

; Function Attrs: nounwind
declare signext i32 @sext_fptoui(double) #0

; Function Attrs: nounwind
define zeroext i32 @zext_fptoui(double %a) #0 {
  %B = ashr i1 true, false
  %LGV = load i32, ptr @G, align 4
  %B2 = xor <2 x i64> splat (i64 1), zeroinitializer
  %C = icmp ugt i32 %LGV, 1
  %1 = fptoui double %a to i32
  store i1 %C, ptr @G.1, align 1
  store i1 %B, ptr @G.7, align 1
  store <2 x i64> %B2, ptr @G.8, align 16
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
  %LGV = load <4 x float>, ptr @G.5, align 16
  %B = fsub <4 x float> splat (float f0x7F7FFFFF), %LGV
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %1 = sitofp i32 %a to double
  %C = icmp ule i32 %a, %a
  %L = load i1, ptr %A, align 1
  store <4 x float> %B, ptr @G.6, align 16
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  store i1 %C, ptr @G.1, align 1
  ret double %1

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  %C2 = icmp slt i32 %a, 65536
  store i1 %C2, ptr poison, align 1
  br label %BB
}

; Function Attrs: nounwind
declare double @sitofp_sext_i32_to_f64(i32 signext) #0

; Function Attrs: nounwind
declare double @sitofp_zext_i32_to_f64(i32 zeroext) #0

attributes #0 = { nounwind }
