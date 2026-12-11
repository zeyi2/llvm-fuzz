; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfhmin -O1 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 -1
@G.1 = global i1 true
@G.2 = global i8 0

; Function Attrs: nounwind
define i32 @fcvt_w_s(float %a) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %1 = fptosi float %a to i32
  %C = fcmp one float %a, f0x7F7FFFFF
  store i1 %C, ptr %A, align 1
  ret i32 %1
}

; Function Attrs: nounwind
define i32 @fcvt_w_s_sat(float %a) #0 {
start:
  %C = fcmp ueq bfloat 9.183550e-41, 9.183550e-41
  %0 = tail call i32 @llvm.fptosi.sat.i32.f32(float %a)
  store i1 %C, ptr @G.1, align 1
  ret i32 %0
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
define float @fcvt_s_wu_load(ptr %p) #0 {
  %A = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A, align 1
  %C = fcmp oeq <4 x float> splat (float f0x7F7FFFFF), splat (float +inf)
  %a = load i32, ptr %p, align 4
  %1 = uitofp i32 %a to float
  store <4 x i1> %C, ptr %A, align 1
  ret float %1
}

; Function Attrs: nounwind
define float @fmv_w_x(i32 %a, i32 %b) #0 {
  %1 = bitcast i32 %a to float
  %B = and i16 0, 0
  %2 = bitcast i32 %b to float
  %3 = fadd float %1, %2
  store i16 %B, ptr @G, align 2
  ret float %3
}

; Function Attrs: nounwind
declare i64 @fcvt_l_s(float) #0

; Function Attrs: nounwind
declare i64 @fcvt_l_s_sat(float) #0

; Function Attrs: nounwind
define i64 @fcvt_lu_s(float %a) #0 {
  %C = fcmp uno float %a, 0.000000e+00
  %1 = fptoui float %a to i64
  store i1 %C, ptr poison, align 1
  ret i64 %1
}

; Function Attrs: nounwind
declare i64 @fcvt_lu_s_sat(float) #0

; Function Attrs: nounwind
declare float @fcvt_s_l(i64) #0

; Function Attrs: nounwind
declare float @fcvt_s_lu(i64) #0

; Function Attrs: nounwind
define float @fcvt_s_w_i8(i8 signext %a) #0 {
  %B = ashr i8 %a, %a
  %1 = sitofp i8 %a to float
  store i8 %B, ptr @G.2, align 1
  ret float %1
}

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
define signext i16 @fcvt_w_s_sat_i16(float %a) #0 {
start:
  %A = alloca i16, align 2
  store i16 poison, ptr %A, align 2
  %0 = tail call i16 @llvm.fptosi.sat.i16.f32(float %a)
  %B = and i16 %0, %0
  store i16 %B, ptr %A, align 2
  ret i16 %0
}

; Function Attrs: nounwind
define zeroext i16 @fcvt_wu_s_i16(float %a) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %1 = fptoui float %a to i16
  %C = fcmp olt float %a, +qnan
  store i1 %C, ptr %A, align 1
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
