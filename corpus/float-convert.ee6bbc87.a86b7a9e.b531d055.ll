; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zba,+c -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global float 4.200000e+01
@G.2 = global i1 false
@G.3 = global i64 42
@G.4 = global float 0.000000e+00
@G.5 = global i128 18446744073709551616

; Function Attrs: nounwind
declare i32 @fcvt_w_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_s_sat(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_s(float) #0

; Function Attrs: nounwind
define i32 @fcvt_wu_s_multiple_use(float %x, ptr %y) #0 {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %a = fptoui float %x to i32
  %b = icmp eq i32 %a, 0
  %c = select i1 %b, i32 1, i32 %a
  %C1 = fcmp ole float 1.401300e-45, f0x7F7FFFFF
  %C = icmp ne i1 %C1, %b
  %G = getelementptr i32, ptr %y, i32 %c
  store i1 %C, ptr @G.2, align 1
  store ptr %G, ptr poison, align 8
  %B = or i1 %C1, %C
  %B2 = shl i32 %c, 2147483647
  store i1 %B, ptr @G.2, align 1
  store i32 %B2, ptr %A, align 4
  ret i32 %c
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
define float @fcvt_s_l(i64 %a) #0 {
  %A20 = alloca i1, align 1
  store i1 poison, ptr %A20, align 1
  %A17 = alloca i1, align 1
  store i1 true, ptr %A17, align 1
  %A14 = alloca i1, align 1
  store i1 false, ptr %A14, align 1
  %A9 = alloca i1, align 1
  store i1 true, ptr %A9, align 1
  %LGV1 = load i64, ptr @G.3, align 4
  %A3 = alloca <4 x i32>, align 16
  store <4 x i32> poison, ptr %A3, align 16
  %A = alloca i1, align 1
  switch i64 %LGV1, label %SW_D [
    i64 6500226136039086122, label %SW_C
    i64 -3906851079333905339, label %SW_C2
    i64 223805376148375791, label %SW_C3
    i64 -3482721505710380013, label %SW_C4
    i64 -7059667731476237126, label %SW_C5
    i64 6217376824653955622, label %SW_C6
    i64 -2138157257439767753, label %SW_C7
    i64 7541118216620123281, label %SW_C8
  ]

BB:                                               ; preds = %SW_C8, %SW_C7, %SW_C6, %SW_C
  %L2 = load <4 x i32>, ptr %A, align 16
  %L = load <4 x i32>, ptr %A, align 16
  store i1 poison, ptr %A, align 1
  %LGV = load float, ptr @G.1, align 4
  %B = add <4 x i32> %L, %L2
  %1 = sitofp i64 %a to float
  %C = fcmp uno float %1, %LGV
  store i1 %C, ptr %A, align 1
  store <4 x i32> %B, ptr %A3, align 16
  ret float %1

SW_D:                                             ; preds = %0
  %LGV21 = load i128, ptr @G.5, align 4
  %C22 = icmp ule i128 %LGV21, 18446744073709551616
  store i1 %C22, ptr %A20, align 1
  ret float 1.000000e+00

SW_C:                                             ; preds = %SW_C, %0
  %L10 = load i1, ptr %A9, align 1
  br i1 %L10, label %SW_C, label %BB

SW_C2:                                            ; preds = %0
  ret float +inf

SW_C3:                                            ; preds = %0
  %LGV11 = load float, ptr @G.4, align 4
  ret float %LGV11

SW_C4:                                            ; preds = %0
  ret float 4.200000e+01

SW_C5:                                            ; preds = %0
  ret float 4.200000e+01

SW_C6:                                            ; preds = %SW_C6, %0
  %L15 = load i1, ptr %A14, align 1
  br i1 %L15, label %BB, label %SW_C6

SW_C7:                                            ; preds = %0
  br label %BB

SW_C8:                                            ; preds = %SW_C8, %0
  %C19 = icmp sgt i64 %a, %a
  %L18 = load i1, ptr %A17, align 1
  store i1 %C19, ptr %A20, align 1
  br i1 %L18, label %SW_C8, label %BB
}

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
  %A3 = alloca i1, align 1
  store i1 poison, ptr %A3, align 1
  %A = alloca i128, align 8
  %L2 = load i16, ptr %A, align 2
  %L1 = load i32, ptr %A, align 4
  %C4 = icmp ule i16 %L2, 32767
  %L = load i32, ptr %A, align 4
  %C2 = icmp ne i32 %L, %L1
  store i128 poison, ptr %A, align 4
  %B = and i128 -1, 1
  %1 = fptosi float %a to i8
  store i1 %C4, ptr @G, align 1
  store i128 %B, ptr %A, align 4
  store i1 %C2, ptr %A3, align 1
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
