; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64d -mattr=+d,+zicond,+zbb,+zvbb,+zfa,+zcb,+zve64d -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 0
@G.1 = global i1 false
@G.2 = global <8 x i8> zeroinitializer
@G.3 = global <8 x i1> zeroinitializer
@G.4 = global <8 x i8> splat (i8 -128)
@G.5 = global i128 42
@G.6 = global i128 18446744073709551616
@G.7 = global double 4.940660e-324
@G.8 = global i64 -1
@G.9 = global i64 1
@G.10 = global float 1.401300e-45
@G.11 = global double +qnan
@G.12 = global i1 false
@G.13 = global double 4.200000e+01
@G.14 = global i16 0
@G.15 = global i16 0

; Function Attrs: nounwind
declare i32 @aext_fptosi(double) #0

; Function Attrs: nounwind
declare signext i32 @sext_fptosi(double) #0

; Function Attrs: nounwind
declare zeroext i32 @zext_fptosi(double) #0

; Function Attrs: nounwind
define i32 @aext_fptoui(double %a) #0 {
  %A = alloca i16, align 2
  store i16 42, ptr %A, align 2
  %LGV8 = load double, ptr @G.11, align 8
  %C = fcmp uno double %LGV8, %LGV8
  %LGV4 = load float, ptr @G.10, align 4
  %LGV3 = load i128, ptr @G.6, align 4
  %LGV2 = load i128, ptr @G.5, align 4
  %LGV = load <8 x i8>, ptr @G.2, align 8
  %L = load i16, ptr %A, align 2
  switch i16 %L, label %SW_D [
    i16 24890, label %SW_C
    i16 19029, label %SW_C1
  ]

BB:                                               ; preds = %SW_C1, %SW_C
  %B9 = fmul double %a, %LGV8
  %C1 = icmp ugt <8 x i8> %LGV, splat (i8 -1)
  %1 = fptoui double %a to i32
  %C2 = icmp ugt <8 x i1> %C1, zeroinitializer
  %B = shl i128 %LGV3, %LGV2
  %C6 = fcmp ord double %B9, %a
  store <8 x i1> %C1, ptr @G.3, align 1
  store i1 %C6, ptr poison, align 1
  store i128 %B, ptr poison, align 4
  store <8 x i1> %C2, ptr @G.3, align 1
  %C5 = fcmp ord float 0.000000e+00, %LGV4
  %B6 = xor <8 x i1> %C2, %C1
  store i1 %C5, ptr poison, align 1
  store i1 %C, ptr @G.12, align 1
  store <8 x i1> %B6, ptr poison, align 1
  ret i32 %1

SW_D:                                             ; preds = %0
  ret i32 -1

SW_C:                                             ; preds = %0
  %B1 = and i128 %LGV3, 0
  store i128 %B1, ptr @G.5, align 4
  br label %BB

SW_C1:                                            ; preds = %SW_C1, %0
  br i1 %C, label %SW_C1, label %BB
}

; Function Attrs: nounwind
declare signext i32 @sext_fptoui(double) #0

; Function Attrs: nounwind
define zeroext i32 @zext_fptoui(double %a) #0 {
  %LGV6 = load i16, ptr @G.14, align 2
  %LGV3 = load double, ptr @G.13, align 8
  %LGV2 = load i64, ptr @G.8, align 4
  %C4 = fcmp une double 4.940660e-324, %LGV3
  %LGV = load i32, ptr @G, align 4
  %B7 = srem i16 0, %LGV6
  %B1 = fmul double %a, 0.000000e+00
  %C = icmp ugt i32 %LGV, 1
  %B2 = urem i1 true, false
  %1 = fptoui double %a to i32
  %B3 = ashr i64 0, %LGV2
  store i1 %C, ptr @G.1, align 1
  %B = srem <8 x i8> splat (i8 16), splat (i8 16)
  %B5 = fdiv double %LGV3, %B1
  %C1 = fcmp ord double %B5, %B1
  store <8 x i8> %B, ptr @G.4, align 8
  store double %B1, ptr @G.7, align 8
  store i64 %B3, ptr @G.9, align 4
  store i1 %B2, ptr @G.1, align 1
  store i1 %C1, ptr @G.12, align 1
  store i1 %C4, ptr @G.1, align 1
  store i16 %B7, ptr @G.15, align 2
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
