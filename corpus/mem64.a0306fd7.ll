; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zfa,+zve64d -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = dso_local global i64 0
@G.1 = global <4 x float> splat (float 1.401300e-45)
@G.2 = global bfloat 3.389530e+38
@G.3 = global ptr poison
@G.4 = global ptr poison

; Function Attrs: nounwind
define dso_local i64 @lb(ptr %a) #0 {
  %1 = getelementptr i8, ptr %a, i32 1
  %2 = load i8, ptr %1, align 1
  %3 = sext i8 %2 to i64
  %G = getelementptr ptr, ptr %a, i16 0
  %4 = load volatile i8, ptr %a, align 1
  store ptr %G, ptr @G.3, align 8
  ret i64 %3
}

; Function Attrs: nounwind
declare dso_local i64 @lh(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lw(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lbu(ptr) #0

; Function Attrs: nounwind
define dso_local i64 @lhu(ptr %a) #0 {
  %1 = getelementptr i16, ptr %a, i32 5
  %L1 = load i1, ptr %1, align 1
  %L = load i128, ptr %1, align 4
  %2 = load i16, ptr %1, align 2
  %3 = zext i16 %2 to i64
  %4 = load volatile i16, ptr %a, align 2
  %5 = zext i16 %4 to i64
  %6 = add i64 %3, %5
  br i1 %L1, label %T, label %F

BB:                                               ; preds = %F, %T
  %G = getelementptr bfloat, ptr %a, i128 %L
  store ptr %G, ptr @G.3, align 8
  ret i64 %6

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %F, %0
  br i1 %L1, label %F, label %BB
}

; Function Attrs: nounwind
declare dso_local i64 @lwu(ptr) #0

; Function Attrs: nounwind
define dso_local void @sb(ptr %a, i8 %b) #0 {
  store i8 %b, ptr %a, align 1
  %1 = getelementptr i8, ptr %a, i32 7
  store i8 %b, ptr %1, align 1
  %G = getelementptr ptr, ptr %1, i8 %b
  store ptr %G, ptr @G.4, align 8
  ret void
}

; Function Attrs: nounwind
declare dso_local void @sh(ptr, i16) #0

; Function Attrs: nounwind
declare dso_local void @sw(ptr, i32) #0

; Function Attrs: nounwind
declare dso_local i64 @ld(ptr) #0

; Function Attrs: nounwind
declare dso_local void @sd(ptr, i64) #0

; Function Attrs: nounwind
define dso_local i64 @load_sext_zext_anyext_i1(ptr %a) #0 {
  %1 = getelementptr i1, ptr %a, i32 1
  %L2 = load i16, ptr %1, align 2
  %L1 = load i16, ptr %1, align 2
  %B = add i16 -1, %L1
  %2 = load i1, ptr %1, align 1
  %G = getelementptr i1, ptr %a, i16 %L2
  %3 = sext i1 %2 to i64
  %4 = getelementptr i1, ptr %a, i32 2
  %5 = load i1, ptr %4, align 1
  %6 = zext i1 %5 to i64
  %7 = add i64 %3, %6
  %8 = load volatile i1, ptr %a, align 1
  store i16 %B, ptr %4, align 2
  store ptr %G, ptr @G.3, align 8
  ret i64 %7
}

; Function Attrs: nounwind
declare dso_local i16 @load_sext_zext_anyext_i1_i16(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @ld_sd_global(i64) #0

declare i64 @lw_near_local(ptr)

declare void @st_near_local(ptr, i64)

define i64 @lw_sw_near_local(ptr %a, i64 %b) {
  %1 = getelementptr inbounds i64, ptr %a, i64 257
  %L1 = load i128, ptr %1, align 4
  %G = getelementptr bfloat, ptr %1, i128 %L1
  %2 = load volatile i64, ptr %G, align 4
  store i64 %b, ptr %1, align 4
  ret i64 %2
}

declare i64 @lw_far_local(ptr)

declare void @st_far_local(ptr, i64)

declare i64 @lw_sw_far_local(ptr, i64)

declare i64 @lw_really_far_local(ptr)

declare void @st_really_far_local(ptr, i64)

define i64 @lw_sw_really_far_local(ptr %a, i64 %b) {
  %A = alloca float, align 4
  store float poison, ptr %A, align 4
  %LGV = load <4 x float>, ptr @G.1, align 16
  %1 = getelementptr inbounds i64, ptr %a, i64 268435200
  %2 = load volatile i64, ptr %1, align 4
  store i64 %b, ptr %1, align 4
  %E = extractelement <4 x float> %LGV, i64 %b
  store float %E, ptr %A, align 4
  ret i64 %2
}

; Function Attrs: nounwind
declare void @addi_fold_crash(i64) #0

declare void @snork(ptr)

attributes #0 = { nounwind }
