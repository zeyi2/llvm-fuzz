; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zvfh -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i128 0
@G.2 = global float +inf
@G.3 = global ptr poison
@G.4 = global ptr poison
@G.5 = global float 0.000000e+00
@G.6 = global double +inf
@G.7 = global double 4.200000e+01
@G.8 = global float 1.000000e+00
@G.9 = global <2 x i64> zeroinitializer
@G.10 = global <2 x i64> zeroinitializer
@G.11 = global float 1.000000e+00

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
define zeroext i16 @fcvt_wu_s_i16(float %a) #0 {
  %A = alloca i16, align 2
  %G = getelementptr ptr, ptr %A, i8 16
  store i16 poison, ptr %A, align 2
  %1 = fptoui float %a to i16
  %B = add i16 %1, -32768
  store i16 %B, ptr %A, align 2
  store ptr %G, ptr @G.3, align 8
  %C3 = fcmp oge float %a, 0.000000e+00
  store ptr %A, ptr @G.4, align 8
  store i1 %C3, ptr @G, align 1
  store ptr %A, ptr %G, align 8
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
  %LGV5 = load <2 x i64>, ptr @G.10, align 16
  %LGV = load i128, ptr @G.1, align 4
  store float %B1, ptr @G.2, align 4
  %LGV1 = load float, ptr @G.8, align 4
  %A = alloca i1, align 1
  %C = fcmp ord float %B1, %B1
  %B2 = fmul float %a, %B1
  %0 = tail call i32 @llvm.fptoui.sat.i32.f32(float %a)
  %B = xor i128 %LGV, 42
  %B4 = or <2 x i64> splat (i64 -9223372036854775808), splat (i64 -1)
  store i128 %B, ptr @G.1, align 4
  store <2 x i64> %B4, ptr @G.9, align 16
  store i1 %C, ptr @G, align 1
  store i1 poison, ptr %A, align 1
  %B6 = shl <2 x i64> %B4, %LGV5
  store <2 x i64> %B6, ptr @G.9, align 16
  %B3 = fdiv float %a, %LGV1
  %LGV8 = load float, ptr @G.11, align 4
  %C9 = fcmp ule float %a, %LGV8
  store float %B2, ptr @G.5, align 4
  store float %B3, ptr @G.5, align 4
  store i1 %C9, ptr %A, align 1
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
