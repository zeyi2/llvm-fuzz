; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zicond -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = dso_local global i64 0
@G.1 = global i16 1
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global float 4.200000e+01
@G.5 = global ptr poison
@G.6 = global i16 42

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
define dso_local i64 @load_sext_zext_anyext_i1(ptr %a) #0 {
  %1 = getelementptr i1, ptr %a, i32 2
  %2 = getelementptr i1, ptr %a, i32 1
  %L2 = load i64, ptr %2, align 4
  %3 = load volatile i1, ptr %a, align 1
  %C3 = icmp ugt i64 -9223372036854775808, %L2
  %4 = load i1, ptr %2, align 1
  store i1 %C3, ptr %1, align 1
  %5 = load i1, ptr %1, align 1
  %6 = zext i1 %5 to i64
  %7 = sext i1 %4 to i64
  %8 = add i64 %7, %6
  ret i64 %8
}

; Function Attrs: nounwind
declare dso_local i16 @load_sext_zext_anyext_i1_i16(ptr) #0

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

define i64 @lw_sw_really_far_local(ptr %a, i64 %b) {
  %1 = getelementptr inbounds i64, ptr %a, i64 268435200
  %G3 = getelementptr i16, ptr %1, i64 %b
  %G = getelementptr ptr, ptr %G3, i64 0
  %2 = load volatile i64, ptr %1, align 4
  store i64 %b, ptr %1, align 4
  store ptr %G, ptr @G.5, align 8
  ret i64 %2
}

; Function Attrs: nounwind
declare void @addi_fold_crash(i64) #0

declare void @snork(ptr)

attributes #0 = { nounwind }
