; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zve64d -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 -128
@G.1 = global i1 true
@G.2 = global float f0x7F7FFFFF
@G.3 = global <2 x i64> splat (i64 1)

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
define float @fcvt_s_w_load(ptr %p) #0 {
  %G = getelementptr <4 x float>, ptr %p, i1 true
  %a = load i32, ptr %p, align 4
  %1 = sitofp i32 %a to float
  store ptr %G, ptr poison, align 8
  ret float %1
}

; Function Attrs: nounwind
declare float @fcvt_s_wu(i32) #0

; Function Attrs: nounwind
declare float @fcvt_s_wu_load(ptr) #0

; Function Attrs: nounwind
define float @fmv_w_x(i32 %a, i32 %b) #0 {
  %1 = bitcast i32 %a to float
  %B = xor i8 -128, -128
  %2 = bitcast i32 %b to float
  %3 = fadd float %1, %2
  store i8 %B, ptr poison, align 1
  ret float %3
}

; Function Attrs: nounwind
declare i64 @fcvt_l_s(float) #0

; Function Attrs: nounwind
define i64 @fcvt_l_s_sat(float %a) #0 {
start:
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %0 = tail call i64 @llvm.fptosi.sat.i64.f32(float %a)
  %B = or i64 %0, %0
  store i64 %B, ptr %A, align 4
  ret i64 %0
}

; Function Attrs: nounwind
declare i64 @fcvt_lu_s(float) #0

; Function Attrs: nounwind
declare i64 @fcvt_lu_s_sat(float) #0

; Function Attrs: nounwind
declare float @fcvt_s_l(i64) #0

; Function Attrs: nounwind
define float @fcvt_s_lu(i64 %a) #0 {
  %LGV = load <2 x i64>, ptr @G.3, align 16
  %B = add <2 x i64> zeroinitializer, %LGV
  %1 = uitofp i64 %a to float
  store <2 x i64> %B, ptr @G.3, align 16
  ret float %1
}

; Function Attrs: nounwind
declare float @fcvt_s_w_i8(i8 signext) #0

; Function Attrs: nounwind
declare float @fcvt_s_wu_i8(i8 zeroext) #0

; Function Attrs: nounwind
declare float @fcvt_s_w_i16(i16 signext) #0

; Function Attrs: nounwind
declare float @fcvt_s_wu_i16(i16 zeroext) #0

; Function Attrs: nounwind
define signext i32 @fcvt_s_w_demanded_bits(i32 signext %0, ptr %1) #0 {
  %A = alloca float, align 4
  store float poison, ptr %A, align 4
  %LGV = load float, ptr @G.2, align 4
  %3 = add i32 %0, 1
  %4 = sitofp i32 %3 to float
  store float %4, ptr %1, align 4
  %B = fsub float %4, %LGV
  store float %B, ptr %A, align 4
  ret i32 %3
}

; Function Attrs: nounwind
declare signext i32 @fcvt_s_wu_demanded_bits(i32 signext, ptr) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_i16(float) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_sat_i16(float) #0

; Function Attrs: nounwind
define zeroext i16 @fcvt_wu_s_i16(float %a) #0 {
  %A = alloca <4 x float>, align 16
  store <4 x float> poison, ptr %A, align 16
  %B = frem <4 x float> splat (float 1.000000e+00), splat (float +inf)
  %1 = fptoui float %a to i16
  store <4 x float> %B, ptr %A, align 16
  ret i16 %1
}

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_sat_i16(float) #0

; Function Attrs: nounwind
define signext i8 @fcvt_w_s_i8(float %a) #0 {
  %LGV = load i8, ptr @G, align 1
  %1 = fptosi float %a to i8
  %C = icmp ule i8 %1, %LGV
  store i1 %C, ptr @G.1, align 1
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
