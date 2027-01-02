; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+a,+zvbb,+c,+m,+zvkb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = dso_local global i64 0
@G.1 = global i1 false
@G.2 = global i1 true
@G.3 = global i32 0

; Function Attrs: nounwind
declare dso_local i64 @lb(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lh(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lw(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lbu(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lhu(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lwu(ptr) #0

; Function Attrs: nounwind
declare dso_local void @sb(ptr, i8) #0

; Function Attrs: nounwind
declare dso_local void @sh(ptr, i16) #0

; Function Attrs: nounwind
declare dso_local void @sw(ptr, i32) #0

; Function Attrs: nounwind
declare dso_local i64 @ld(ptr) #0

; Function Attrs: nounwind
declare dso_local void @sd(ptr, i64) #0

; Function Attrs: nounwind
declare dso_local i64 @load_sext_zext_anyext_i1(ptr) #0

; Function Attrs: nounwind
define dso_local i16 @load_sext_zext_anyext_i1_i16(ptr %a) #0 {
  %A = alloca i16, align 2
  %L5 = load i1, ptr %A, align 1
  store i16 poison, ptr %A, align 2
  %B = or i64 -1, 42
  %G = getelementptr i32, ptr %a, i1 %L5
  %1 = getelementptr i1, ptr %a, i32 1
  %2 = load i1, ptr %1, align 1
  %B3 = or i1 %2, %2
  %3 = sext i1 %2 to i16
  %4 = getelementptr i1, ptr %a, i32 2
  %L = load i1, ptr %4, align 1
  %B2 = urem i16 42, %3
  %5 = load i1, ptr %4, align 1
  %6 = zext i1 %5 to i16
  %B1 = lshr i1 %5, %L
  %7 = add i16 %3, %6
  %8 = load volatile i1, ptr %a, align 1
  store i64 %B, ptr %4, align 4
  store i1 %B1, ptr @G.1, align 1
  store i16 %B2, ptr %A, align 2
  store i1 %B3, ptr @G.2, align 1
  store ptr %G, ptr %4, align 8
  ret i16 %7
}

; Function Attrs: nounwind
declare dso_local i64 @ld_sd_global(i64) #0

declare i64 @lw_near_local(ptr)

declare void @st_near_local(ptr, i64)

declare i64 @lw_sw_near_local(ptr, i64)

declare i64 @lw_far_local(ptr)

declare void @st_far_local(ptr, i64)

declare i64 @lw_sw_far_local(ptr, i64)

declare i64 @lw_really_far_local(ptr)

declare void @st_really_far_local(ptr, i64)

declare i64 @lw_sw_really_far_local(ptr, i64)

; Function Attrs: nounwind
declare void @addi_fold_crash(i64) #0

declare void @snork(ptr)

attributes #0 = { nounwind }
