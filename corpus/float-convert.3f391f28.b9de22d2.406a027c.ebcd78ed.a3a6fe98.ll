; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zve32x -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 1
@G.1 = global i16 -32768
@G.2 = global i1 true
@G.3 = global i1 false
@G.4 = global float 4.200000e+01
@G.5 = global i32 0
@G.6 = global i1 false
@G.7 = global float 1.401300e-45
@G.8 = global i64 4294967296
@G.9 = global <2 x i64> splat (i64 -9223372036854775808)
@G.10 = global i1 true
@G.11 = global i128 18446744073709551616
@G.12 = global i8 127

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
declare signext i32 @fmv_x_w(float, float) #0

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
declare zeroext i16 @fcvt_wu_s_i16(float) #0

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_sat_i16(float) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_i8(float) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(float) #0

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(float %a) #0 {
  %A15 = alloca i1, align 1
  store i1 false, ptr %A15, align 1
  %LGV11 = load i128, ptr @G.11, align 4
  %A10 = alloca ptr, align 8
  store ptr poison, ptr %A10, align 8
  %A = alloca float, align 4
  store float poison, ptr %A, align 4
  %G = getelementptr i8, ptr %A, i64 0
  %LGV3 = load i64, ptr @G.8, align 4
  %LGV1 = load float, ptr @G.7, align 4
  %B5 = fsub float %a, %a
  %C = fcmp true float %a, %a
  switch i128 %LGV11, label %SW_D [
    i128 13786876954433602395, label %SW_C
    i128 1588475446095603070, label %SW_C12
    i128 13250204311248170010, label %SW_C13
  ]

BB:                                               ; preds = %SW_C, %SW_D
  %B2 = fadd float %a, %LGV1
  %C6 = fcmp oeq float %a, %a
  %C1 = fcmp one float %a, 4.200000e+01
  %B1 = srem <2 x i64> splat (i64 1), splat (i64 42)
  %LGV = load i1, ptr @G.3, align 1
  %1 = fptoui float %a to i8
  %B3 = shl i1 true, %C
  %B4 = add i64 1, %LGV3
  %B = xor i1 true, %LGV
  store i1 %B, ptr @G.2, align 1
  store i1 %B3, ptr @G.3, align 1
  store i1 %C1, ptr @G.6, align 1
  store float %B2, ptr @G.4, align 4
  store i64 %B4, ptr @G.8, align 4
  store <2 x i64> %B1, ptr @G.9, align 16
  store float %B5, ptr %A, align 4
  store i1 %C6, ptr @G.10, align 1
  store ptr %G, ptr %A10, align 8
  ret i8 %1

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  %LGV14 = load i1, ptr @G.3, align 1
  %L = load i1, ptr %A15, align 1
  br i1 %L, label %SW_C, label %BB

SW_C12:                                           ; preds = %0
  ret i8 0

SW_C13:                                           ; preds = %0
  %LGV16 = load i8, ptr @G.12, align 1
  ret i8 %LGV16
}

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_sat_i8(float) #0

; Function Attrs: nounwind
declare zeroext i32 @fcvt_wu_s_sat_zext(float) #0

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
