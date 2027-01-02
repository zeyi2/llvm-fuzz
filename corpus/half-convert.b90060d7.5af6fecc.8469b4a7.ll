; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi lp64d -mattr=+d,+zfhmin,+zvfh,+zicsr -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 -1
@G.1 = global i1 true
@G.2 = global i16 1
@G.3 = global i32 2147483647
@G.4 = global i1 false
@G.5 = global i16 42
@G.6 = global half 0.000000e+00
@G.7 = global i1 true
@G.8 = global i64 1
@G.9 = global half 4.200000e+01
@G.10 = global <4 x i32> zeroinitializer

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
define signext i32 @fcvt_wu_h_signext(half %a) #0 {
  %1 = fptoui half %a to i32
  %C = fcmp one half %a, 5.960460e-08
  %C1 = fcmp ult half %a, 6.550400e+04
  store i1 %C, ptr poison, align 1
  %C4 = fcmp ord half %a, 6.550400e+04
  %C3 = fcmp olt half %a, %a
  store i1 %C1, ptr @G.7, align 1
  %B = urem i64 9223372036854775807, 0
  %C2 = fcmp uno half %a, %a
  store i1 %C2, ptr @G.1, align 1
  store i1 %C3, ptr @G.1, align 1
  store i1 %C4, ptr poison, align 1
  store i64 %B, ptr poison, align 4
  ret i32 %1
}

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
define signext i32 @fcvt_h_w_demanded_bits(i32 signext %0, ptr %1) #0 {
  %A3 = alloca i1, align 1
  store i1 true, ptr %A3, align 1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i8, ptr @G, align 1
  %3 = add i32 %0, 1
  switch i8 %LGV, label %SW_D [
    i8 -34, label %SW_C
    i8 -66, label %SW_C1
    i8 -70, label %SW_C2
    i8 9, label %SW_C3
    i8 81, label %SW_C4
  ]

BB:                                               ; preds = %SW_C4, %SW_C3, %SW_C2, %SW_C
  %4 = sitofp i32 %3 to half
  store half %4, ptr %1, align 2
  ret i32 %3

SW_D:                                             ; preds = %2
  ret i32 %0

SW_C:                                             ; preds = %2
  br label %BB

SW_C1:                                            ; preds = %2
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB1:                                              ; preds = %F, %T
  ret i32 %3

SW_C2:                                            ; preds = %SW_C2, %2
  %LGV5 = load i1, ptr @G.1, align 1
  br i1 %LGV5, label %BB, label %SW_C2

SW_C3:                                            ; preds = %2
  br label %BB

SW_C4:                                            ; preds = %2
  %LGV1 = load <4 x i32>, ptr @G.10, align 16
  %C = icmp sgt <4 x i32> splat (i32 65536), %LGV1
  store <4 x i1> %C, ptr poison, align 1
  br label %BB

T:                                                ; preds = %T, %SW_C1
  %L4 = load i1, ptr %A3, align 1
  br i1 %L, label %T, label %BB1

F:                                                ; preds = %SW_C1
  br label %BB1
}

; Function Attrs: nounwind
declare signext i32 @fcvt_h_wu_demanded_bits(i32 signext, ptr) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_i16(half) #0

; Function Attrs: nounwind
declare signext i16 @fcvt_w_s_sat_i16(half) #0

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_i16(half) #0

; Function Attrs: nounwind
declare zeroext i16 @fcvt_wu_s_sat_i16(half) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_i8(half) #0

; Function Attrs: nounwind
declare signext i8 @fcvt_w_s_sat_i8(half) #0

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(half %a) #0 {
  %A3 = alloca i64, align 8
  store i64 poison, ptr %A3, align 4
  %LGV2 = load i64, ptr @G.8, align 4
  %A = alloca i1, align 1
  %L4 = load i64, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %LGV = load half, ptr @G.6, align 2
  %1 = fptoui half %a to i8
  %C = fcmp ugt half %a, 4.200000e+01
  %G = getelementptr i1, ptr %A, i64 %L4
  store i1 %C, ptr @G.1, align 1
  %C1 = fcmp ult half 0.000000e+00, %LGV
  store i1 %C1, ptr %A, align 1
  %B = and i64 -1, %LGV2
  store i64 %B, ptr %G, align 4
  store i64 %B, ptr @G.8, align 4
  ret i8 %1
}

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_sat_i8(half) #0

; Function Attrs: nounwind
declare zeroext i32 @fcvt_wu_h_sat_zext(half) #0

; Function Attrs: nounwind
define signext i32 @fcvt_w_h_sat_sext(half %a) #0 {
start:
  %A1 = alloca i1, align 1
  store i1 poison, ptr %A1, align 1
  %LGV = load half, ptr @G.9, align 2
  %A = alloca half, align 2
  store half poison, ptr %A, align 2
  %C = fcmp false half %a, %LGV
  %0 = tail call i32 @llvm.fptosi.sat.i32.f16(half %a)
  %B = fadd half %a, %a
  %C1 = fcmp ogt half %LGV, 5.960460e-08
  store half %B, ptr %A, align 2
  store i1 %C, ptr %A1, align 1
  store i1 %C1, ptr @G.4, align 1
  ret i32 %0
}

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
