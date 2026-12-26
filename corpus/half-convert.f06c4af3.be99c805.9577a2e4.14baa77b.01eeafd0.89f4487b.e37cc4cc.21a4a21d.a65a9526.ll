; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi lp64d -mattr=+d,+zfh,+f,+zbs,+zicsr -O2 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global half +qnan
@G.1 = global double 0.000000e+00
@G.2 = global i1 false
@G.3 = global double 4.940660e-324
@G.4 = global i16 -1
@G.5 = global i16 0
@G.6 = global float f0x7F7FFFFF
@G.7 = global double +inf
@G.8 = global i1 false
@G.9 = global i1 false
@G.10 = global half 1.000000e+00
@G.11 = global i1 true

; Function Attrs: nounwind
declare i16 @fcvt_si_h(half) #0

; Function Attrs: nounwind
declare i16 @fcvt_si_h_sat(half) #0

; Function Attrs: nounwind
declare i16 @fcvt_ui_h(half) #0

; Function Attrs: nounwind
declare i16 @fcvt_ui_h_sat(half) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_h(half) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_w_h_signext(half) #0

; Function Attrs: nounwind
declare i32 @fcvt_w_h_sat(half) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_wu_h_signext(half) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_h(half) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_h_multiple_use(half, ptr) #0

; Function Attrs: nounwind
declare i32 @fcvt_wu_h_sat(half) #0

; Function Attrs: nounwind
declare i64 @fcvt_l_h(half) #0

; Function Attrs: nounwind
declare i64 @fcvt_l_h_sat(half) #0

; Function Attrs: nounwind
declare i64 @fcvt_lu_h(half) #0

; Function Attrs: nounwind
declare i64 @fcvt_lu_h_sat(half) #0

; Function Attrs: nounwind
declare half @fcvt_h_si(i16) #0

; Function Attrs: nounwind
declare half @fcvt_h_si_signext(i16 signext) #0

; Function Attrs: nounwind
declare half @fcvt_h_ui(i16) #0

; Function Attrs: nounwind
declare half @fcvt_h_ui_zeroext(i16 zeroext) #0

; Function Attrs: nounwind
declare half @fcvt_h_w(i32) #0

; Function Attrs: nounwind
declare half @fcvt_h_w_load(ptr) #0

; Function Attrs: nounwind
declare half @fcvt_h_wu(i32) #0

; Function Attrs: nounwind
declare half @fcvt_h_wu_load(ptr) #0

; Function Attrs: nounwind
declare half @fcvt_h_l(i64) #0

; Function Attrs: nounwind
declare half @fcvt_h_lu(i64) #0

; Function Attrs: nounwind
declare half @fcvt_h_s(float) #0

; Function Attrs: nounwind
declare float @fcvt_s_h(half) #0

; Function Attrs: nounwind
declare half @fcvt_h_d(double) #0

; Function Attrs: nounwind
declare double @fcvt_d_h(half) #0

; Function Attrs: nounwind
declare half @bitcast_h_i16(i16) #0

; Function Attrs: nounwind
declare i16 @bitcast_i16_h(half) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_h_w_demanded_bits(i32 signext, ptr) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_h_wu_demanded_bits(i32 signext, ptr) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_i16(half) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_sat_i16(half) #0

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_i16(half) #0

; Function Attrs: nounwind
define zeroext i16 @fcvt_wu_s_sat_i16(half %a) #0 {
start:
  %LGV4 = load float, ptr @G.6, align 4
  %B4 = fadd half %a, 6.550400e+04
  %C6 = fcmp ugt half %a, %B4
  %0 = tail call i16 @llvm.fptoui.sat.i16.f16(half %a)
  %C = fcmp ord float +inf, %LGV4
  %A = alloca i1, align 1
  %L = load float, ptr %A, align 4
  %B2 = ashr i16 %0, %0
  %C3 = fcmp ueq half %a, %a
  %C5 = fcmp oeq float %LGV4, %L
  %LGV1 = load i16, ptr @G.4, align 2
  %C1 = fcmp ueq half %a, +qnan
  store i1 %C3, ptr %A, align 1
  store i1 %C1, ptr @G.8, align 1
  %C4 = fcmp ole float %LGV4, 1.000000e+00
  %B = and i16 %0, %LGV1
  store i16 %B, ptr @G.5, align 2
  %C2 = icmp ugt i1 %C5, %C4
  %B1 = or i1 %C4, %C4
  store i1 %C, ptr @G.2, align 1
  store i1 %B1, ptr @G.2, align 1
  store i1 %C2, ptr poison, align 1
  %B3 = lshr i1 %C2, %C1
  store i1 poison, ptr %A, align 1
  store i16 %B2, ptr poison, align 2
  store i1 %B3, ptr @G.9, align 1
  store half %B4, ptr %A, align 2
  store i1 %C6, ptr @G.9, align 1
  ret i16 %0
}

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_i8(half) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(half) #0

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(half %a) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV2 = load double, ptr @G.7, align 8
  %B7 = fadd half %a, %a
  %C7 = fcmp ueq half %a, %B7
  %LGV1 = load double, ptr @G.3, align 8
  %C1 = fcmp ult half %a, %B7
  %C = fcmp one half %a, %a
  store i1 %C1, ptr %A, align 1
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F
  %LGV = load double, ptr @G.1, align 8
  %1 = fptoui half %a to i8
  %B = fmul double %LGV, %B1
  store i1 %B2, ptr @G.2, align 1
  store double %B, ptr @G.1, align 8
  ret i8 %1

T:                                                ; preds = %0
  %B8 = mul i8 -128, 127
  store i1 %C7, ptr poison, align 1
  store i8 %B8, ptr poison, align 1
  ret i8 -1

F:                                                ; preds = %0
  %B1 = fdiv double %LGV1, 4.200000e+01
  %C6 = fcmp ole double %LGV2, %LGV1
  %B4 = fdiv half %B7, 0.000000e+00
  store half %B4, ptr @G.10, align 2
  store i1 %C6, ptr @G.11, align 1
  %B2 = sdiv i1 %C6, %C6
  br label %BB
}

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_sat_i8(half) #0

; Function Attrs: nounwind
declare zeroext i32 @fcvt_wu_h_sat_zext(half) #0

; Function Attrs: nounwind
declare signext i32 @fcvt_w_h_sat_sext(half) #0

; Function Attrs: nounwind
declare void @fcvt_h_q(fp128, ptr) #0

declare fp128 @fcvt_q_h(ptr)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.fptosi.sat.i16.f16(half) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fptosi.sat.i32.f16(half) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fptosi.sat.i64.f16(half) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.fptosi.sat.i8.f16(half) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.fptoui.sat.i16.f16(half) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fptoui.sat.i32.f16(half) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fptoui.sat.i64.f16(half) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.fptoui.sat.i8.f16(half) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
