; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zba,+d,+a -O1 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global float 4.200000e+01
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global i32 -2147483648
@G.5 = global i8 -1
@G.6 = global i8 42
@G.7 = global i64 0
@G.8 = global i8 0
@G.9 = global i32 -1

; Function Attrs: nounwind
declare i32 @fcvt_w_s(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_s_sat(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_s(float) #0

; Function Attrs: nounwind
define i32 @fcvt_wu_s_multiple_use(float %x, ptr %y) #0 {
  %A1 = alloca i1, align 1
  store i1 poison, ptr %A1, align 1
  %A13 = alloca i1, align 1
  store i1 false, ptr %A13, align 1
  %A11 = alloca i1, align 1
  store i1 false, ptr %A11, align 1
  %A = alloca i8, align 1
  store i8 127, ptr %A, align 1
  %G = getelementptr ptr, ptr %A, i1 false
  %LGV = load i1, ptr @G.3, align 1
  %a = fptoui float %x to i32
  %b = icmp eq i32 %a, 0
  %c = select i1 %b, i32 1, i32 %a
  %C = icmp ugt i32 %a, 1
  store ptr %G, ptr poison, align 8
  store i32 %c, ptr @G.9, align 4
  switch i1 %LGV, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C1
  ]

BB:                                               ; preds = %BB1
  store i1 %C, ptr @G.2, align 1
  ret i32 %c

SW_D:                                             ; preds = %0
  %LGV2 = load i32, ptr @G.4, align 4
  ret i32 %LGV2

SW_C:                                             ; preds = %0
  %G16 = getelementptr i32, ptr %G, i1 true
  store ptr %G16, ptr %A13, align 8
  ret i32 0

SW_C1:                                            ; preds = %0
  %LGV3 = load i64, ptr @G.7, align 4
  %C4 = icmp ne i64 1, %LGV3
  store i1 %C4, ptr poison, align 1
  %C5 = icmp ule i1 %LGV, false
  store i1 %C5, ptr @G, align 1
  %L = load i8, ptr %A, align 1
  store i8 %L, ptr poison, align 1
  switch i8 %L, label %SW_D2 [
    i8 48, label %SW_C3
    i8 -19, label %SW_C4
    i8 64, label %SW_C5
    i8 95, label %SW_C6
    i8 -105, label %SW_C7
    i8 4, label %SW_C8
    i8 27, label %SW_C9
  ]

BB1:                                              ; preds = %SW_C9, %SW_C8, %SW_C7, %SW_C6, %SW_C4, %SW_C3, %SW_D2
  br label %BB

SW_D2:                                            ; preds = %SW_C1
  br label %BB1

SW_C3:                                            ; preds = %SW_C3, %SW_C1
  br i1 %b, label %SW_C3, label %BB1

SW_C4:                                            ; preds = %SW_C4, %SW_C1
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %BB1, label %SW_C4

SW_C5:                                            ; preds = %SW_C1
  %B = fmul float %x, %x
  store float %B, ptr poison, align 4
  ret i32 0

SW_C6:                                            ; preds = %SW_C6, %SW_C1
  br i1 %b, label %BB1, label %SW_C6

SW_C7:                                            ; preds = %SW_C7, %SW_C1
  %L14 = load i1, ptr %A13, align 1
  store i1 %L14, ptr %A1, align 1
  br i1 %L14, label %BB1, label %SW_C7

SW_C8:                                            ; preds = %SW_C1
  br label %BB1

SW_C9:                                            ; preds = %SW_C1
  br label %BB1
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
  %A = alloca i8, align 1
  store i8 poison, ptr %A, align 1
  %LGV = load i8, ptr @G.5, align 1
  %C3 = fcmp false float %a, f0x7F7FFFFF
  %B = or i8 -1, %LGV
  %B1 = fadd float %a, %a
  %C = fcmp ueq float %a, %a
  %1 = fptosi float %a to i8
  %B4 = or i8 %LGV, 1
  store i1 %C, ptr @G, align 1
  store i8 %B, ptr @G.6, align 1
  store float %B1, ptr @G.1, align 4
  store i1 %C3, ptr @G.2, align 1
  store i8 %B4, ptr @G.8, align 1
  store i8 %B, ptr %A, align 1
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
