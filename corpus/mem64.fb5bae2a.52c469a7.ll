; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = dso_local global i64 0
@G.1 = global i16 1
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global float 4.200000e+01
@G.5 = global ptr poison
@G.6 = global i32 2147483647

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
define dso_local i64 @ld(ptr %a) #0 {
  %LGV1 = load i32, ptr @G.6, align 4
  %A = alloca i1, align 1
  %L = load i32, ptr %A, align 4
  %B = sub i32 %L, %LGV1
  store i1 poison, ptr %A, align 1
  %LGV = load i1, ptr @G.3, align 1
  %1 = getelementptr i64, ptr %a, i32 10
  %2 = load i64, ptr %1, align 4
  %3 = load volatile i64, ptr %a, align 4
  %C = icmp ne i1 %LGV, false
  store i1 %C, ptr %A, align 1
  store i32 %B, ptr %1, align 4
  ret i64 %2
}

; Function Attrs: nounwind
declare dso_local void @sd(ptr, i64) #0

; Function Attrs: nounwind
define dso_local i64 @load_sext_zext_anyext_i1(ptr %a) #0 {
  %LGV1 = load i1, ptr @G.2, align 1
  %1 = getelementptr i1, ptr %a, i32 1
  %L = load i1, ptr %1, align 1
  %G1 = getelementptr i1, ptr %a, i1 %L
  %C = icmp ne i1 %L, %LGV1
  %2 = load i1, ptr %1, align 1
  %3 = sext i1 %2 to i64
  %4 = getelementptr i1, ptr %a, i32 2
  %5 = load i1, ptr %4, align 1
  %G2 = getelementptr ptr, ptr %a, i1 %2
  %6 = zext i1 %5 to i64
  %7 = add i64 %3, %6
  %8 = load volatile i1, ptr %a, align 1
  store i1 %C, ptr %4, align 1
  %G = getelementptr i1, ptr %a, i64 %6
  store ptr %G, ptr @G.5, align 8
  store ptr %G1, ptr %G2, align 8
  ret i64 %7
}

; Function Attrs: nounwind
define dso_local i16 @load_sext_zext_anyext_i1_i16(ptr %a) #0 {
  %1 = getelementptr i1, ptr %a, i32 1
  %L2 = load i64, ptr %1, align 4
  %L1 = load <8 x i8>, ptr %1, align 8
  %L = load <8 x i8>, ptr %1, align 8
  %2 = load i1, ptr %1, align 1
  %C = icmp uge <8 x i8> %L, %L1
  %3 = sext i1 %2 to i16
  %4 = getelementptr i1, ptr %a, i32 2
  %5 = load i1, ptr %4, align 1
  %6 = zext i1 %5 to i16
  %7 = add i16 %3, %6
  %G = getelementptr i16, ptr %1, i64 %L2
  %8 = load volatile i1, ptr %a, align 1
  store <8 x i1> %C, ptr %4, align 1
  store ptr %G, ptr poison, align 8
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
