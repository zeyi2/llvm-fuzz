; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zba,+zvkb,+zbb -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global float 4.200000e+01
@G.2 = global i1 false
@G.3 = global i1 true
@G.4 = global i16 1
@G.5 = global i8 42
@G.6 = global <4 x i32> zeroinitializer
@G.7 = global <4 x i32> splat (i32 1)
@G.8 = global float 1.401300e-45
@G.9 = global i32 2147483647

; Function Attrs: nounwind
declare i32 @fcvt_w_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_s_sat(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_s(float) #0

; Function Attrs: nounwind
define i32 @fcvt_wu_s_multiple_use(float %x, ptr %y) #0 {
  %LGV3 = load i1, ptr @G.3, align 1
  %LGV = load i1, ptr @G.3, align 1
  %a = fptoui float %x to i32
  %b = icmp eq i32 %a, 0
  %c = select i1 %b, i32 1, i32 %a
  %B2 = ashr <4 x i32> zeroinitializer, splat (i32 1)
  %B = or i1 %LGV, false
  %C1 = fcmp ole float 1.401300e-45, f0x7F7FFFFF
  %G = getelementptr i32, ptr %y, i32 %c
  store i1 %C1, ptr @G.2, align 1
  store ptr %G, ptr poison, align 8
  %B1 = add i1 %b, %B
  store i1 %B, ptr @G, align 1
  br i1 %C1, label %T, label %F

BB:                                               ; preds = %F
  store i1 %B1, ptr @G, align 1
  store <4 x i32> %B2, ptr @G.6, align 16
  ret i32 %c

T:                                                ; preds = %0
  %LGV4 = load i32, ptr @G.9, align 4
  ret i32 %LGV4

F:                                                ; preds = %0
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
  %A13 = alloca i1, align 1
  store i1 poison, ptr %A13, align 1
  %A14 = alloca i1, align 1
  store i1 false, ptr %A14, align 1
  %A11 = alloca i1, align 1
  store i1 true, ptr %A11, align 1
  %LGV = load i16, ptr @G.4, align 2
  %A5 = alloca i1, align 1
  store i1 poison, ptr %A5, align 1
  %A3 = alloca i1, align 1
  store i1 poison, ptr %A3, align 1
  %A = alloca i128, align 8
  %L3 = load float, ptr %A, align 4
  %C4 = fcmp une float %a, %L3
  %L2 = load float, ptr %A, align 4
  %B3 = fdiv float %a, %L2
  %L1 = load i32, ptr %A, align 4
  %L = load i32, ptr %A, align 4
  %C2 = icmp ne i32 %L, %L1
  %B12 = or i1 %C4, true
  store i128 poison, ptr %A, align 4
  %C = fcmp ueq float %a, %a
  %B = and i128 -1, 1
  %1 = fptosi float %a to i8
  store i1 %B12, ptr %A13, align 1
  switch i16 %LGV, label %SW_D [
    i16 -290, label %SW_C
    i16 27341, label %SW_C6
    i16 16805, label %SW_C7
    i16 22499, label %SW_C8
  ]

BB:                                               ; preds = %SW_C8, %SW_C7, %SW_C6, %SW_D
  store i1 %C, ptr @G, align 1
  store i128 %B, ptr %A, align 4
  store i1 %C2, ptr %A3, align 1
  store float %B3, ptr @G.1, align 4
  store i1 %C4, ptr %A5, align 1
  ret i8 %1

SW_D:                                             ; preds = %0
  %LGV2 = load float, ptr @G.8, align 4
  %B4 = fmul float %a, %LGV2
  store float %B4, ptr %A14, align 4
  br label %BB

SW_C:                                             ; preds = %0
  %G = getelementptr ptr, ptr %A, i32 %L
  %LGV9 = load i8, ptr @G.5, align 1
  store ptr %G, ptr poison, align 8
  ret i8 %LGV9

SW_C6:                                            ; preds = %SW_C6, %0
  %B1 = add <4 x i32> splat (i32 42), splat (i32 65536)
  %C6 = fcmp ule float %a, +inf
  store <4 x i32> %B1, ptr @G.7, align 16
  store i1 %C6, ptr %A14, align 1
  br i1 %C2, label %BB, label %SW_C6

SW_C7:                                            ; preds = %SW_C7, %0
  %L12 = load i1, ptr %A11, align 1
  %G9 = getelementptr <4 x i32>, ptr %A11, i1 %L12
  store ptr %G9, ptr %A14, align 8
  br i1 %L12, label %BB, label %SW_C7

SW_C8:                                            ; preds = %SW_C8, %0
  %L15 = load i1, ptr %A14, align 1
  br i1 %L15, label %BB, label %SW_C8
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
