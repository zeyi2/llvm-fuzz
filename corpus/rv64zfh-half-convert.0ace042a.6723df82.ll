; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi lp64f -mattr=+zfh,+m -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i16 1
@G.2 = global half +inf
@G.3 = global i32 0
@G.4 = global i1 true

; Function Attrs: nounwind
define i32 @aext_fptosi(half %a) #0 {
  %A2 = alloca i16, align 2
  store i16 poison, ptr %A2, align 2
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load i16, ptr @G.1, align 2
  %C = icmp sgt i16 1, %LGV1
  %1 = fptosi half %a to i32
  %B = and i16 0, -1
  store i1 %C, ptr %A, align 1
  store i16 %B, ptr %A2, align 2
  ret i32 %1
}

; Function Attrs: nounwind
define signext i32 @sext_fptosi(half %a) #0 {
  %LGV = load i32, ptr @G.3, align 4
  %1 = fptosi half %a to i32
  %C = icmp ule i32 %LGV, %1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F, %T
  store i1 %C, ptr @G.4, align 1
  %B = sub i32 %1, 0
  store i32 %LGV, ptr @G.3, align 4
  ret i32 %B

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %F, %0
  br i1 %C, label %F, label %BB
}

; Function Attrs: nounwind
declare zeroext i32 @zext_fptosi(half) #0

; Function Attrs: nounwind
define i32 @aext_fptoui(half %a) #0 {
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  %1 = fptoui half %a to i32
  %B = fsub half %a, 5.960460e-08
  store half %B, ptr poison, align 2
  ret i32 %1

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare signext i32 @sext_fptoui(half) #0

; Function Attrs: nounwind
define zeroext i32 @zext_fptoui(half %a) #0 {
  %C = fcmp oge half %a, %a
  %B = fdiv half %a, +inf
  %1 = fptoui half %B to i32
  store i1 %C, ptr @G, align 1
  ret i32 %1
}

; Function Attrs: nounwind
declare i16 @bcvt_f16_to_aext_i16(half, half) #0

; Function Attrs: nounwind
declare signext i16 @bcvt_f16_to_sext_i16(half, half) #0

; Function Attrs: nounwind
declare zeroext i16 @bcvt_f16_to_zext_i16(half, half) #0

; Function Attrs: nounwind
declare half @bcvt_i64_to_f16_via_i16(i64, i64) #0

; Function Attrs: nounwind
declare half @uitofp_aext_i32_to_f16(i32) #0

; Function Attrs: nounwind
define half @uitofp_sext_i32_to_f16(i32 signext %a) #0 {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %LGV = load half, ptr @G.2, align 2
  %1 = uitofp i32 %a to half
  %C = fcmp oeq half %1, %LGV
  %B = and i32 %a, %a
  store i1 %C, ptr @G, align 1
  store i32 %B, ptr %A, align 4
  ret half %1
}

; Function Attrs: nounwind
declare half @uitofp_zext_i32_to_f16(i32 zeroext) #0

; Function Attrs: nounwind
declare half @sitofp_aext_i32_to_f16(i32) #0

; Function Attrs: nounwind
declare half @sitofp_sext_i32_to_f16(i32 signext) #0

; Function Attrs: nounwind
declare half @sitofp_zext_i32_to_f16(i32 zeroext) #0

attributes #0 = { nounwind }
