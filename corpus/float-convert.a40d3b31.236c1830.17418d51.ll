; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+f -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> splat (float +inf)
@G.1 = global <4 x float> splat (float f0x7F7FFFFF)
@G.2 = global i32 2147483647
@G.3 = global float 1.401300e-45
@G.4 = global i1 true
@G.5 = global i1 true
@G.6 = global i1 true
@G.7 = global i32 65536
@G.8 = global i64 0
@G.9 = global ptr poison
@G.10 = global i16 -1

; Function Attrs: nounwind
define i32 @fcvt_w_s(float %a) #0 {
  %A = alloca i16, align 2
  store i16 poison, ptr %A, align 2
  %LGV = load i1, ptr @G.6, align 1
  switch i1 %LGV, label %SW_D [
    i1 true, label %SW_C
    i1 false, label %SW_C1
  ]

BB:                                               ; preds = %SW_C1, %SW_D
  %C = icmp sge i8 42, -128
  %1 = fptosi float %a to i32
  br i1 %LGV, label %T, label %F

BB2:                                              ; preds = %F, %T
  store i1 %C, ptr poison, align 1
  ret i32 %1

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  %LGV2 = load i32, ptr @G.7, align 4
  ret i32 %LGV2

SW_C1:                                            ; preds = %0
  %B = sdiv i16 -1, 1
  store i16 %B, ptr %A, align 2
  br label %BB

T:                                                ; preds = %BB
  br label %BB2

F:                                                ; preds = %BB
  br label %BB2
}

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
  %A = alloca <4 x i1>, align 1
  %L = load i16, ptr %A, align 2
  %G = getelementptr float, ptr %p, i64 -1
  store <4 x i1> poison, ptr %A, align 1
  %LGV1 = load <4 x float>, ptr %G, align 16
  %LGV = load <4 x float>, ptr @G, align 16
  %G6 = getelementptr half, ptr %G, i16 %L
  %G3 = getelementptr ptr, ptr %G, i16 %L
  %C = fcmp ugt <4 x float> %LGV, %LGV1
  %a = load i32, ptr %p, align 4
  %1 = sitofp i32 %a to float
  store <4 x i1> %C, ptr %G6, align 1
  store ptr %G3, ptr @G.9, align 8
  ret float %1
}

; Function Attrs: nounwind
declare float @fcvt_s_wu(i32) #0

; Function Attrs: nounwind
declare float @fcvt_s_wu_load(ptr) #0

; Function Attrs: nounwind
define float @fmv_w_x(i32 %a, i32 %b) #0 {
  %A10 = alloca i1, align 1
  store i1 false, ptr %A10, align 1
  %A11 = alloca i1, align 1
  store i1 false, ptr %A11, align 1
  %A9 = alloca i1, align 1
  store i1 false, ptr %A9, align 1
  %A = alloca i64, align 8
  store i64 0, ptr %A, align 4
  %1 = bitcast i32 %a to float
  %C = fcmp olt float %1, %1
  %L = load i64, ptr %A, align 4
  switch i64 %L, label %SW_D [
    i64 5177511101640478081, label %SW_C
    i64 1746960746968715025, label %SW_C1
    i64 -1985631944739950468, label %SW_C2
    i64 -4090400240097553287, label %SW_C3
    i64 -8353082413401506348, label %SW_C4
    i64 81154729185582525, label %SW_C5
    i64 -2970771427866349181, label %SW_C6
    i64 4814704955113743135, label %SW_C7
  ]

BB:                                               ; preds = %SW_C7, %SW_C6, %SW_C5, %SW_C3, %SW_C2, %BB1, %SW_C
  %2 = bitcast i32 %b to float
  %3 = fadd float %1, %2
  store i1 %C, ptr @G.4, align 1
  ret float %3

SW_D:                                             ; preds = %0
  ret float %1

SW_C:                                             ; preds = %SW_C, %0
  br i1 %C, label %BB, label %SW_C

SW_C1:                                            ; preds = %BB1, %0
  %LGV2 = load i16, ptr @G.10, align 2
  switch i16 %LGV2, label %SW_D3 [
    i16 27082, label %SW_C8
  ]

BB1:                                              ; preds = %SW_C8, %SW_D3
  %LGV = load i1, ptr @G.5, align 1
  br i1 %LGV, label %BB, label %SW_C1

SW_C2:                                            ; preds = %SW_C2, %0
  %LGV8 = load i1, ptr @G.5, align 1
  %L10 = load i1, ptr %A9, align 1
  br i1 %L10, label %SW_C2, label %BB

SW_C3:                                            ; preds = %0
  br label %BB

SW_C4:                                            ; preds = %0
  ret float +qnan

SW_C5:                                            ; preds = %0
  br label %BB

SW_C6:                                            ; preds = %SW_C6, %0
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %BB, label %SW_C6

SW_C7:                                            ; preds = %0
  br label %BB

SW_D3:                                            ; preds = %SW_C1
  br label %BB1

SW_C8:                                            ; preds = %SW_C8, %SW_C1
  %L11 = load i1, ptr %A10, align 1
  br i1 %L11, label %BB1, label %SW_C8
}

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
declare signext i8 @fcvt_w_s_sat_i8(float) #0

; Function Attrs: nounwind
define zeroext i8 @fcvt_wu_s_i8(float %a) #0 {
  %LGV = load i64, ptr @G.8, align 4
  %A = alloca i1, align 1
  %L1 = load i32, ptr %A, align 4
  %L = load i64, ptr %A, align 4
  store i1 poison, ptr %A, align 1
  %1 = fptoui float %a to i8
  %C1 = icmp sle i8 %1, 1
  %C = fcmp one float %a, %a
  store i1 %C, ptr @G.4, align 1
  %G = getelementptr float, ptr %A, i32 %L1
  store i1 %C1, ptr %A, align 1
  %C2 = icmp ugt i64 %L, %LGV
  store i1 %C2, ptr %G, align 1
  ret i8 %1
}

; Function Attrs: nounwind
declare zeroext i8 @fcvt_wu_s_sat_i8(float) #0

; Function Attrs: nounwind
declare zeroext i32 @fcvt_wu_s_sat_zext(float) #0

; Function Attrs: nounwind
define signext i32 @fcvt_w_s_sat_sext(float %a) #0 {
start:
  %A6 = alloca i1, align 1
  store i1 true, ptr %A6, align 1
  %A = alloca i8, align 1
  store i8 127, ptr %A, align 1
  %LGV1 = load float, ptr @G.3, align 4
  %C1 = fcmp oge float %a, %a
  %0 = tail call i32 @llvm.fptosi.sat.i32.f32(float %a)
  %B = xor i32 %0, 2147483647
  %C = fcmp une float %a, %LGV1
  store i1 %C, ptr poison, align 1
  %L = load i8, ptr %A, align 1
  switch i8 %L, label %SW_D [
    i8 -77, label %SW_C
    i8 -61, label %SW_C2
    i8 -31, label %SW_C3
    i8 -100, label %SW_C4
    i8 -25, label %SW_C5
  ]

BB:                                               ; preds = %SW_C5, %SW_C3, %SW_C, %SW_D
  store i32 %B, ptr poison, align 4
  store i1 %C1, ptr @G.4, align 1
  ret i32 %0

SW_D:                                             ; preds = %start
  br label %BB

SW_C:                                             ; preds = %start
  br label %BB

SW_C2:                                            ; preds = %start
  ret i32 1

SW_C3:                                            ; preds = %start
  br label %BB

SW_C4:                                            ; preds = %start
  ret i32 %B

SW_C5:                                            ; preds = %SW_C5, %start
  %LGV = load i1, ptr @G.6, align 1
  %L7 = load i1, ptr %A6, align 1
  br i1 %L7, label %SW_C5, label %BB
}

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
