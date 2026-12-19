; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfhmin -O0 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i128 0
@G.2 = global float +inf
@G.3 = global ptr poison
@G.4 = global ptr poison
@G.5 = global i8 16
@G.6 = global i8 -128
@G.7 = global i32 0
@G.8 = global i1 false

; Function Attrs: nounwind
declare i32 @fcvt_w_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_s_sat(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_s_multiple_use(float, ptr) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_s_sat(float) #0

; Function Attrs: nounwind
define signext i32 @fmv_x_w(float %a, float %b) #0 {
  %A12 = alloca i1, align 1
  store i1 true, ptr %A12, align 1
  %A = alloca i32, align 4
  %L1 = load <4 x i32>, ptr %A, align 16
  %L = load <4 x i32>, ptr %A, align 16
  store i32 poison, ptr %A, align 4
  %B1 = mul i32 -1, 0
  %1 = fadd float %a, %b
  %C = fcmp ueq bfloat 0.000000e+00, 4.200000e+01
  %2 = bitcast float %1 to i32
  store i1 %C, ptr @G, align 1
  %B = xor i1 %C, %C
  store i1 %B, ptr poison, align 1
  %B2 = or <4 x i32> %L, %L1
  store i32 %B1, ptr %A, align 4
  store <4 x i32> %B2, ptr poison, align 16
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F, %T
  %LGV = load i8, ptr @G.6, align 1
  switch i8 %LGV, label %SW_D [
    i8 -61, label %SW_C
    i8 13, label %SW_C4
    i8 1, label %SW_C5
    i8 3, label %SW_C6
    i8 113, label %SW_C7
    i8 -121, label %SW_C8
    i8 54, label %SW_C9
    i8 -111, label %SW_C10
  ]

BB3:                                              ; preds = %SW_C10, %SW_C9, %SW_C8, %SW_C7, %SW_C5, %SW_C4, %SW_D
  ret i32 %2

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB

SW_D:                                             ; preds = %SW_D, %BB
  %L13 = load i1, ptr %A12, align 1
  br i1 %L13, label %BB3, label %SW_D

SW_C:                                             ; preds = %BB
  %LGV14 = load i32, ptr @G.7, align 4
  ret i32 %LGV14

SW_C4:                                            ; preds = %BB
  %B18 = frem float %b, 1.000000e+00
  store float %B18, ptr @G.2, align 4
  br label %BB3

SW_C5:                                            ; preds = %BB
  br label %BB3

SW_C6:                                            ; preds = %BB
  ret i32 %B1

SW_C7:                                            ; preds = %BB
  br label %BB3

SW_C8:                                            ; preds = %SW_C8, %BB
  %LGV15 = load i1, ptr @G.8, align 1
  br i1 %LGV15, label %SW_C8, label %BB3

SW_C9:                                            ; preds = %BB
  br label %BB3

SW_C10:                                           ; preds = %BB
  br label %BB3
}

; Function Attrs: nounwind
declare float @fcvt_s_w(i32) #0

; Function Attrs: nounwind
declare float @fcvt_s_w_load(ptr) #0

; Function Attrs: nounwind
declare float @fcvt_s_wu(i32) #0

; Function Attrs: nounwind
declare float @fcvt_s_wu_load(ptr) #0

; Function Attrs: nounwind
declare float @fmv_w_x(i32, i32) #0

; Function Attrs: nounwind
declare i64 @fcvt_l_s(float) #0

; Function Attrs: nounwind
declare i64 @fcvt_l_s_sat(float) #0

; Function Attrs: nounwind
declare i64 @fcvt_lu_s(float) #0

; Function Attrs: nounwind
declare i64 @fcvt_lu_s_sat(float) #0

; Function Attrs: nounwind
declare float @fcvt_s_l(i64) #0

; Function Attrs: nounwind
declare float @fcvt_s_lu(i64) #0

; Function Attrs: nounwind
declare float @fcvt_s_w_i8(i8 signext) #0

; Function Attrs: nounwind
declare float @fcvt_s_wu_i8(i8 zeroext) #0

; Function Attrs: nounwind
declare float @fcvt_s_w_i16(i16 signext) #0

; Function Attrs: nounwind
declare float @fcvt_s_wu_i16(i16 zeroext) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_s_w_demanded_bits(i32 signext, ptr) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_s_wu_demanded_bits(i32 signext, ptr) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_i16(float) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_sat_i16(float) #0

; Function Attrs: nounwind
define zeroext i16 @fcvt_wu_s_i16(float %a) #0 {
  %LGV = load i8, ptr @G.5, align 1
  %A = alloca i16, align 2
  %G = getelementptr ptr, ptr %A, i8 16
  store i16 poison, ptr %A, align 2
  %1 = fptoui float %a to i16
  %B = add i16 %1, -32768
  store i16 %B, ptr %A, align 2
  store ptr %G, ptr @G.3, align 8
  %B1 = shl i8 %LGV, -128
  store ptr %A, ptr @G.4, align 8
  store i8 %B1, ptr @G.5, align 1
  ret i16 %1
}

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_sat_i16(float) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_i8(float) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(float) #0

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_i8(float) #0

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_sat_i8(float) #0

; Function Attrs: nounwind
define zeroext i32 @fcvt_wu_s_sat_zext(float %a) #0 {
start:
  %B1 = fadd float %a, %a
  %C1 = fcmp oge float %B1, %B1
  store float %B1, ptr @G.2, align 4
  %LGV = load i128, ptr @G.1, align 4
  %0 = tail call i32 @llvm.fptoui.sat.i32.f32(float %a)
  %B = xor i128 %LGV, 42
  store i128 %B, ptr @G.1, align 4
  store i1 %C1, ptr @G, align 1
  ret i32 %0
}

; Function Attrs: nounwind
declare signext i32 @fcvt_w_s_sat_sext(float) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.fptosi.sat.i16.f32(float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fptosi.sat.i32.f32(float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fptosi.sat.i64.f32(float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.fptosi.sat.i8.f32(float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.fptoui.sat.i16.f32(float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fptoui.sat.i32.f32(float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fptoui.sat.i64.f32(float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.fptoui.sat.i8.f32(float) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
