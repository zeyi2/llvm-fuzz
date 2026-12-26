; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zvfh,+zfhmin,+zfa -O2 -code-model=small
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
@G.9 = global <4 x i32> splat (i32 1)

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
define signext i8 @fcvt_w_s_i8(float %a) #0 {
  %A11 = alloca i1, align 1
  store i1 poison, ptr %A11, align 1
  %LGV3 = load <4 x i32>, ptr @G.7, align 16
  %A = alloca i1, align 1
  %L3 = load bfloat, ptr %A, align 2
  %C5 = icmp uge <4 x i32> splat (i32 2147483647), %LGV3
  %L5 = load float, ptr %A, align 4
  %L = load float, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %B = fdiv float %a, %a
  %LGV2 = load float, ptr @G.4, align 4
  %C7 = fcmp une bfloat 1.000000e+00, %L3
  %C6 = fcmp uno float %a, %L5
  %LGV = load i16, ptr @G.1, align 2
  %1 = fptosi float %a to i8
  %C = icmp ne i16 %LGV, 256
  store i1 %C, ptr @G.2, align 1
  %C4 = fcmp uno float %LGV2, %L
  store i1 %C4, ptr %A, align 1
  %C10 = fcmp une float %a, 0.000000e+00
  store i1 %C6, ptr @G.3, align 1
  store float %B, ptr poison, align 4
  store <4 x i1> %C5, ptr @G.8, align 1
  store i1 %C7, ptr @G.2, align 1
  store i1 %C10, ptr %A11, align 1
  ret i8 %1
}

; Function Attrs: nounwind
define signext i8 @fcvt_w_s_sat_i8(float %a) #0 {
start:
  %B = fmul float %a, 1.000000e+00
  %C1 = fcmp one float %B, %a
  %A = alloca i128, align 8
  store i128 0, ptr %A, align 4
  %L = load i128, ptr %A, align 4
  store i1 %C1, ptr %A, align 1
  switch i128 %L, label %SW_D [
    i128 8698013369201570883, label %SW_C
  ]

BB:                                               ; preds = %SW_C
  %0 = tail call i8 @llvm.fptosi.sat.i8.f32(float %B)
  %C = icmp eq <8 x i8> splat (i8 16), zeroinitializer
  store <8 x i1> %C, ptr poison, align 1
  ret i8 %0

SW_D:                                             ; preds = %start
  ret i8 0

SW_C:                                             ; preds = %start
  %LGV = load <4 x i32>, ptr @G.9, align 16
  %C3 = icmp sge <4 x i32> %LGV, splat (i32 65536)
  store <4 x i1> %C3, ptr %A, align 1
  br label %BB
}

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(float %a) #0 {
  %C1 = fcmp olt bfloat 4.200000e+01, +inf
  %1 = fptoui float %a to i8
  %C = fcmp ole float %a, %a
  store i1 %C, ptr @G.2, align 1
  store i1 %C1, ptr @G.3, align 1
  %C3 = fcmp ule float %a, 1.401300e-45
  %C4 = fcmp oge float %a, %a
  store i1 %C4, ptr @G.6, align 1
  store i1 %C3, ptr @G.6, align 1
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
