; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+f,+zvfh,+a -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i128 0
@G.2 = global float +inf
@G.3 = global ptr poison
@G.4 = global ptr poison
@G.5 = global i1 false
@G.6 = global i32 42
@G.7 = global float 1.000000e+00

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
  %LGV = load i1, ptr @G.5, align 1
  %1 = fadd float %a, %b
  %2 = bitcast float %1 to i32
  %B1 = mul i32 -1, 0
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %C = fcmp ueq bfloat 0.000000e+00, 4.200000e+01
  store i32 %B1, ptr %A, align 4
  store i1 %C, ptr @G, align 1
  %B = xor i1 %C, %C
  %G = getelementptr float, ptr %A, i1 %LGV
  store i1 %B, ptr poison, align 1
  store ptr %G, ptr @G.3, align 8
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
  %A2 = alloca float, align 4
  store float poison, ptr %A2, align 4
  %A = alloca i16, align 2
  %G = getelementptr ptr, ptr %A, i8 16
  store i16 poison, ptr %A, align 2
  %1 = fptoui float %a to i16
  %B1 = fadd float %a, %a
  %B = add i16 %1, -32768
  store i16 %B, ptr %A, align 2
  store ptr %G, ptr @G.3, align 8
  store ptr %A, ptr @G.4, align 8
  store float %B1, ptr %A2, align 4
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
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %B1 = fadd float %a, %a
  %C = fcmp ord float %B1, %B1
  store float %B1, ptr @G.2, align 4
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %T
  %LGV = load i128, ptr @G.1, align 4
  %0 = tail call i32 @llvm.fptoui.sat.i32.f32(float %a)
  %B = xor i128 %LGV, 42
  store i128 %B, ptr @G.1, align 4
  store i1 %C, ptr @G, align 1
  ret i32 %0

T:                                                ; preds = %start
  %B3 = fsub float %a, %a
  store float %B3, ptr @G.7, align 4
  br label %BB

F:                                                ; preds = %start
  %LGV1 = load i32, ptr @G.6, align 4
  ret i32 %LGV1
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
