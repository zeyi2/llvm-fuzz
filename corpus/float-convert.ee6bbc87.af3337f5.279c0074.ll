; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zba,+zfa -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global float 4.200000e+01
@G.2 = global i1 false
@G.3 = global i32 42
@G.4 = global i1 true
@G.5 = global <4 x float> splat (float 4.200000e+01)
@G.6 = global i8 42
@G.7 = global i128 -170141183460469231731687303715884105728
@G.8 = global ptr poison

; Function Attrs: nounwind
define i32 @fcvt_w_s(float %a) #0 {
  %C = fcmp ueq double +inf, +qnan
  %1 = fptosi float %a to i32
  store i1 %C, ptr poison, align 1
  %C2 = fcmp oeq double +qnan, f0x7FEFFFFFFFFFFFFF
  store i1 %C2, ptr @G, align 1
  ret i32 %1
}

; Function Attrs: nounwind
declare i32 @fcvt_w_s_sat(float) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_s(float) #0

; Function Attrs: nounwind
define i32 @fcvt_wu_s_multiple_use(float %x, ptr %y) #0 {
  %A = alloca <4 x i1>, align 1
  %G = getelementptr ptr, ptr %y, i128 -170141183460469231731687303715884105728
  store <4 x i1> poison, ptr %A, align 1
  %LGV1 = load <4 x float>, ptr @G.5, align 16
  %LGV = load i32, ptr @G.3, align 4
  %a = fptoui float %x to i32
  %b = icmp eq i32 %a, 0
  %c = select i1 %b, i32 1, i32 %a
  %C = icmp ugt i32 %a, 1
  store i1 %C, ptr @G.2, align 1
  %B = shl nuw i32 %c, %LGV
  %C2 = fcmp une <4 x float> splat (float 1.000000e+00), %LGV1
  store i32 %B, ptr @G.3, align 4
  store <4 x i1> %C2, ptr %A, align 1
  store ptr %G, ptr @G.8, align 8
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
  %LGV3 = load i128, ptr @G.7, align 4
  %LGV = load i8, ptr @G.6, align 1
  %B = xor i128 %LGV3, 0
  %C = fcmp ueq float %a, %a
  %1 = fptosi float %a to i8
  store i1 %C, ptr @G, align 1
  %C1 = fcmp ugt float %a, %a
  store i1 %C1, ptr @G.4, align 1
  %C2 = icmp ule i8 -1, %LGV
  store i1 %C2, ptr @G.4, align 1
  %C4 = icmp sgt i128 -1, %LGV3
  store i1 %C4, ptr @G.2, align 1
  store i128 %B, ptr @G.7, align 4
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
