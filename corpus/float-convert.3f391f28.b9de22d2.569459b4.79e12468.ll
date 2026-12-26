; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zvfh -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 1
@G.1 = global i16 -32768
@G.2 = global i1 true
@G.3 = global i1 false
@G.4 = global float 4.200000e+01
@G.5 = global i32 0
@G.6 = global i1 true
@G.7 = global <4 x i32> splat (i32 -2147483648)
@G.8 = global <4 x i1> zeroinitializer
@G.9 = global half +inf
@G.10 = global i1 false
@G.11 = global i8 0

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
define signext i8 @fcvt_w_s_sat_i8(float %a) #0 {
start:
  %A7 = alloca i1, align 1
  store i1 false, ptr %A7, align 1
  %B = fmul float %a, 1.000000e+00
  %A = alloca i128, align 8
  store i128 0, ptr %A, align 4
  %L = load i128, ptr %A, align 4
  switch i128 %L, label %SW_D [
    i128 8698013369201570883, label %SW_C
  ]

BB:                                               ; preds = %BB5
  %0 = phi float [ %a, %BB5 ]
  %1 = tail call i8 @llvm.fptosi.sat.i8.f32(float %0)
  %C = icmp eq <8 x i8> splat (i8 16), zeroinitializer
  %C4 = icmp sle i8 %1, -1
  store <8 x i1> %C, ptr poison, align 1
  store i1 %C4, ptr %A, align 1
  ret i8 %1

SW_D:                                             ; preds = %start
  %C2 = fcmp true float %a, %B
  %LGV = load half, ptr @G.9, align 2
  %B1 = fmul half 1.000000e+00, %LGV
  store half %B1, ptr %A, align 2
  store i1 %C2, ptr @G.6, align 1
  ret i8 0

SW_C:                                             ; preds = %start
  %LGV6 = load i1, ptr @G.6, align 1
  %L8 = load i1, ptr %A7, align 1
  br i1 %L8, label %T, label %F

BB5:                                              ; preds = %T
  br label %BB

T:                                                ; preds = %SW_C
  br label %BB5

F:                                                ; preds = %SW_C
  %LGV9 = load i8, ptr @G.11, align 1
  ret i8 %LGV9
}

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(float %a) #0 {
  %C = icmp sgt i32 0, 2147483647
  %LGV = load i1, ptr @G.3, align 1
  %1 = fptoui float %a to i8
  %B = xor i1 true, %LGV
  %C1 = fcmp olt float %a, %a
  %B2 = or i1 true, %LGV
  store i1 %B, ptr @G.2, align 1
  store i1 %C, ptr @G.3, align 1
  %C3 = fcmp ule float %a, 1.401300e-45
  store i1 %B2, ptr @G.6, align 1
  store i1 %C3, ptr @G.6, align 1
  store i1 %C1, ptr @G.3, align 1
  %C4 = icmp sle i8 %1, 42
  store i1 %C4, ptr @G.10, align 1
  ret i8 %1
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
