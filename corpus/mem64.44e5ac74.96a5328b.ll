; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zba,+zfhmin -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = dso_local global i64 0
@G.1 = global i1 true
@G.2 = global i1 true
@G.3 = global <2 x i64> splat (i64 1)
@G.4 = global ptr poison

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
  %1 = getelementptr i1, ptr %a, i32 2
  %L = load i16, ptr %1, align 2
  %G3 = getelementptr <2 x i64>, ptr %1, i16 %L
  %2 = load i1, ptr %1, align 1
  %3 = zext i1 %2 to i16
  %G = getelementptr ptr, ptr %a, i8 1
  %4 = load volatile i1, ptr %a, align 1
  %B = add i16 %3, %L
  store ptr %G, ptr @G.4, align 8
  store ptr %G3, ptr @G.4, align 8
  ret i16 %B
}

; Function Attrs: nounwind
define dso_local i64 @ld_sd_global(i64 %a) #0 {
  %LGV = load i1, ptr @G.1, align 1
  %1 = load volatile i64, ptr @G, align 4
  store i64 %a, ptr @G, align 4
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  %B = xor <2 x i64> splat (i64 42), splat (i64 -1)
  %2 = getelementptr i64, ptr @G, i64 9
  %3 = load volatile i64, ptr %2, align 4
  store i64 %a, ptr %2, align 4
  store <2 x i64> %B, ptr @G.3, align 16
  ret i64 %1

T:                                                ; preds = %T, %0
  %LGV1 = load i1, ptr @G.2, align 1
  br i1 %LGV1, label %BB, label %T

F:                                                ; preds = %0
  br label %BB
}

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
