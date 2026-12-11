; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 2147483647
@G.1 = global float +inf
@G.2 = global i32 -1
@G.3 = global i1 false
@G.4 = global i1 true
@G.5 = global i8 0

; Function Attrs: nounwind
declare i32 @fcvt_w_s(float) #0

; Function Attrs: nounwind
define i32 @fcvt_w_s_sat(float %a) #0 {
start:
  %LGV = load i32, ptr @G.2, align 4
  switch i32 %LGV, label %SW_D [
    i32 610655651, label %SW_C
    i32 140225184, label %SW_C1
    i32 -1587020006, label %SW_C2
    i32 -1025051377, label %SW_C3
    i32 971275002, label %SW_C4
  ]

BB:                                               ; preds = %SW_C4, %SW_C2, %SW_C1, %SW_C
  %0 = tail call i32 @llvm.fptosi.sat.i32.f32(float %a)
  ret i32 %0

SW_D:                                             ; preds = %start
  ret i32 -2147483648

SW_C:                                             ; preds = %start
  br label %BB

SW_C1:                                            ; preds = %SW_C1, %start
  %LGV5 = load i1, ptr @G.3, align 1
  br i1 %LGV5, label %SW_C1, label %BB

SW_C2:                                            ; preds = %start
  br label %BB

SW_C3:                                            ; preds = %start
  %LGV6 = load i32, ptr @G.2, align 4
  ret i32 1

SW_C4:                                            ; preds = %start
  br label %BB
}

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
define i64 @fcvt_lu_s_sat(float %a) #0 {
start:
  %C = fcmp ogt float %a, %a
  %0 = tail call i64 @llvm.fptoui.sat.i64.f32(float %a)
  store i1 %C, ptr poison, align 1
  ret i64 %0
}

; Function Attrs: nounwind
declare float @fcvt_s_l(i64) #0

; Function Attrs: nounwind
declare float @fcvt_s_lu(i64) #0

; Function Attrs: nounwind
declare float @fcvt_s_w_i8(i8 signext) #0

; Function Attrs: nounwind
define float @fcvt_s_wu_i8(i8 zeroext %a) #0 {
  %1 = uitofp i8 %a to float
  %B = fadd float %1, f0x7F7FFFFF
  store float %B, ptr @G.1, align 4
  ret float %1
}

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
  %1 = fptoui float %a to i16
  %C = fcmp oeq float %a, +inf
  store i1 %C, ptr @G.4, align 1
  ret i16 %1
}

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_sat_i16(float) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_i8(float) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(float) #0

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(float %a) #0 {
  %LGV = load i1, ptr @G.4, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F
  %1 = fptoui float %a to i8
  ret i8 %1

T:                                                ; preds = %0
  %LGV1 = load i8, ptr @G.5, align 1
  ret i8 %LGV1

F:                                                ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_sat_i8(float) #0

; Function Attrs: nounwind
define zeroext i32 @fcvt_wu_s_sat_zext(float %a) #0 {
start:
  %0 = tail call i32 @llvm.fptoui.sat.i32.f32(float %a)
  %B = lshr i32 %0, 1
  store i32 %B, ptr @G, align 4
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
