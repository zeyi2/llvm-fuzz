; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zicond -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = dso_local global i64 0
@G.1 = global i16 1
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global float 4.200000e+01
@G.5 = global ptr poison

; Function Attrs: nounwind
declare dso_local i64 @lb(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lh(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lw(ptr) #0

; Function Attrs: nounwind
declare dso_local i64 @lbu(ptr) #0

; Function Attrs: nounwind
define dso_local i64 @lhu(ptr %a) #0 {
  %1 = getelementptr i16, ptr %a, i32 5
  %L = load i16, ptr %1, align 2
  %2 = load i16, ptr %1, align 2
  %B = ashr i16 %2, %L
  %3 = zext i16 %2 to i64
  %4 = load volatile i16, ptr %a, align 2
  %5 = zext i16 %4 to i64
  %6 = add i64 %3, %5
  store i16 %B, ptr @G.1, align 2
  ret i64 %6
}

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
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i1, ptr @G.3, align 1
  %1 = getelementptr i64, ptr %a, i32 10
  %2 = load i64, ptr %1, align 4
  %3 = load volatile i64, ptr %a, align 4
  %C = icmp ne i1 %LGV, false
  store i1 %C, ptr %A, align 1
  ret i64 %2
}

; Function Attrs: nounwind
declare dso_local void @sd(ptr, i64) #0

; Function Attrs: nounwind
define dso_local i64 @load_sext_zext_anyext_i1(ptr %a) #0 {
  %LGV1 = load i1, ptr @G.2, align 1
  %1 = getelementptr i1, ptr %a, i32 1
  %L = load i1, ptr %1, align 1
  %C = icmp ne i1 %L, %LGV1
  %2 = load i1, ptr %1, align 1
  %3 = sext i1 %2 to i64
  %4 = getelementptr i1, ptr %a, i32 2
  %5 = load i1, ptr %4, align 1
  %6 = zext i1 %5 to i64
  %7 = add i64 %3, %6
  %8 = load volatile i1, ptr %a, align 1
  store i1 %C, ptr %4, align 1
  ret i64 %7
}

; Function Attrs: nounwind
define dso_local i16 @load_sext_zext_anyext_i1_i16(ptr %a) #0 {
  %1 = getelementptr i1, ptr %a, i32 1
  %L1 = load <8 x i8>, ptr %1, align 8
  %L = load <8 x i8>, ptr %1, align 8
  %2 = load i1, ptr %1, align 1
  %C = icmp uge <8 x i8> %L, %L1
  %3 = sext i1 %2 to i16
  %4 = getelementptr i1, ptr %a, i32 2
  %5 = load i1, ptr %4, align 1
  %6 = zext i1 %5 to i16
  %7 = add i16 %3, %6
  %8 = load volatile i1, ptr %a, align 1
  store <8 x i1> %C, ptr %4, align 1
  ret i16 %7
}

; Function Attrs: nounwind
declare dso_local i64 @ld_sd_global(i64) #0

declare i64 @lw_near_local(ptr)

declare void @st_near_local(ptr, i64)

define i64 @lw_sw_near_local(ptr %a, i64 %b) {
  %G = getelementptr float, ptr %a, i1 true
  %1 = getelementptr inbounds i64, ptr %a, i64 257
  %2 = load volatile i64, ptr %1, align 4
  store i64 %b, ptr %1, align 4
  store ptr %G, ptr %1, align 8
  ret i64 %2
}

declare i64 @lw_far_local(ptr)

define void @st_far_local(ptr %a, i64 %b) {
  %G = getelementptr ptr, ptr %a, i64 %b
  %1 = getelementptr inbounds i64, ptr %a, i64 4095
  store i64 %b, ptr %1, align 4
  store ptr %G, ptr %1, align 8
  ret void
}

declare i64 @lw_sw_far_local(ptr, i64)

declare i64 @lw_really_far_local(ptr)

declare void @st_really_far_local(ptr, i64)

define i64 @lw_sw_really_far_local(ptr %a, i64 %b) {
  %1 = getelementptr inbounds i64, ptr %a, i64 268435200
  %G = getelementptr ptr, ptr %a, i64 0
  %2 = load volatile i64, ptr %1, align 4
  store i64 %b, ptr %1, align 4
  store ptr %G, ptr @G.5, align 8
  ret i64 %2
}

; Function Attrs: nounwind
declare void @addi_fold_crash(i64) #0

declare void @snork(ptr)

attributes #0 = { nounwind }
