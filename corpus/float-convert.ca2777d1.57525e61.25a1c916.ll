; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i128 0
@G.2 = global float +inf
@G.3 = global ptr poison
@G.4 = global ptr poison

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
  %A5 = alloca <4 x float>, align 16
  store <4 x float> poison, ptr %A5, align 16
  %C7 = fcmp une float %a, 4.200000e+01
  %A3 = alloca <4 x i1>, align 1
  %L = load <4 x float>, ptr %A3, align 16
  store <4 x i1> poison, ptr %A3, align 1
  %A = alloca i32, align 4
  %L1 = load <4 x float>, ptr %A, align 16
  store i32 poison, ptr %A, align 4
  %S = shufflevector <4 x float> %L1, <4 x float> %L, <4 x i32> poison
  %B1 = mul i32 -1, 0
  %1 = fadd float %a, %b
  %C = fcmp ueq bfloat 0.000000e+00, 4.200000e+01
  %2 = bitcast float %1 to i32
  store i1 %C, ptr @G, align 1
  %B = xor i1 %C, %C
  store i1 %B, ptr poison, align 1
  store i32 %B1, ptr %A, align 4
  %C2 = fcmp ule <4 x float> splat (float f0x7F7FFFFF), %L1
  store <4 x i1> %C2, ptr %A3, align 1
  store <4 x float> %S, ptr %A5, align 16
  store i1 %C7, ptr %A, align 1
  ret i32 %2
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
  %A2 = alloca i1, align 1
  store i1 poison, ptr %A2, align 1
  %A = alloca i16, align 2
  %L = load float, ptr %A, align 4
  %G = getelementptr ptr, ptr %A, i8 16
  %L1 = load float, ptr %G, align 4
  store i16 poison, ptr %A, align 2
  %1 = fptoui float %a to i16
  %C = fcmp uno float %L, %L1
  %B = add i16 %1, -32768
  store i16 %B, ptr %A, align 2
  store ptr %G, ptr @G.3, align 8
  store ptr %A, ptr @G.4, align 8
  store i1 %C, ptr %A2, align 1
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
  %A4 = alloca i1, align 1
  store i1 poison, ptr %A4, align 1
  %A = alloca i1, align 1
  %L = load float, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %B1 = fadd float %a, %a
  store float %B1, ptr @G.2, align 4
  %C = fcmp ule float %a, %B1
  %C1 = fcmp false float %a, %a
  %LGV = load i128, ptr @G.1, align 4
  %0 = tail call i32 @llvm.fptoui.sat.i32.f32(float %a)
  %B = xor i128 %LGV, 42
  store i128 %B, ptr @G.1, align 4
  store i1 %C1, ptr @G, align 1
  %C3 = fcmp one float %L, %B1
  store i1 %C, ptr %A, align 1
  store i1 %C3, ptr %A4, align 1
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
