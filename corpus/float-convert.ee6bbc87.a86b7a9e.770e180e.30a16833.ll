; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zba,+zvkb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global float 4.200000e+01
@G.2 = global i1 false
@G.3 = global i1 true
@G.4 = global i8 0
@G.5 = global float 1.000000e+00

; Function Attrs: nounwind
declare i32 @fcvt_w_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_s_sat(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_s(float) #0

; Function Attrs: nounwind
define i32 @fcvt_wu_s_multiple_use(float %x, ptr %y) #0 {
  %LGV13 = load i8, ptr @G.4, align 1
  %A11 = alloca i1, align 1
  store i1 true, ptr %A11, align 1
  %A8 = alloca i1, align 1
  store i1 true, ptr %A8, align 1
  %A = alloca i32, align 4
  store i32 -2147483648, ptr %A, align 4
  %LGV = load i1, ptr @G.3, align 1
  %L = load i32, ptr %A, align 4
  switch i32 %L, label %SW_D [
    i32 495709560, label %SW_C
    i32 -797087694, label %SW_C1
    i32 -1846836838, label %SW_C2
    i32 -1648722309, label %SW_C3
    i32 1347583997, label %SW_C4
    i32 -1839343861, label %SW_C5
    i32 -702569175, label %SW_C6
  ]

BB:                                               ; preds = %SW_C6, %SW_C4, %SW_C3, %SW_C2, %SW_C1, %SW_D
  %a = fptoui float %x to i32
  %b = icmp eq i32 %a, 0
  %c = select i1 %b, i32 1, i32 %a
  %B = or i1 %LGV, false
  %C1 = fcmp ole float 1.401300e-45, f0x7F7FFFFF
  %G = getelementptr i32, ptr %y, i32 %c
  store i1 %C1, ptr @G.2, align 1
  store ptr %G, ptr poison, align 8
  store i1 %B, ptr @G, align 1
  ret i32 %c

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  ret i32 0

SW_C1:                                            ; preds = %0
  br label %BB

SW_C2:                                            ; preds = %SW_C2, %0
  %LGV7 = load i1, ptr @G.3, align 1
  %L9 = load i1, ptr %A8, align 1
  br i1 %L9, label %BB, label %SW_C2

SW_C3:                                            ; preds = %SW_C3, %0
  %LGV10 = load i1, ptr @G.3, align 1
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %BB, label %SW_C3

SW_C4:                                            ; preds = %0
  %1 = phi i8 [ %LGV13, %0 ]
  store i8 %1, ptr @G.4, align 1
  br label %BB

SW_C5:                                            ; preds = %0
  ret i32 %L

SW_C6:                                            ; preds = %0
  br label %BB
}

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
define signext i8 @fcvt_w_s_i8(float %a) #0 {
  %LGV = load float, ptr @G.5, align 4
  %A3 = alloca i1, align 1
  store i1 poison, ptr %A3, align 1
  %A = alloca i128, align 8
  %L1 = load i32, ptr %A, align 4
  %L = load i32, ptr %A, align 4
  %C2 = icmp ne i32 %L, %L1
  store i128 poison, ptr %A, align 4
  %C = fcmp ueq float %a, %a
  %B = and i128 -1, 1
  %1 = fptosi float %a to i8
  store i1 %C, ptr @G, align 1
  %B4 = fsub float 4.200000e+01, %LGV
  store i128 %B, ptr %A, align 4
  store i1 %C2, ptr %A3, align 1
  store float %B4, ptr @G.1, align 4
  ret i8 %1
}

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(float) #0

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_i8(float) #0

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
