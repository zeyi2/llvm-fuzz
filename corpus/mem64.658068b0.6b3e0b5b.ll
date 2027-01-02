; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zvbb,+a -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

%struct.quux = type { i32, [0 x i8] }

@G = dso_local global i64 0
@G.1 = global i1 false
@G.2 = global i1 true
@G.3 = global ptr poison
@G.4 = global i1 false

; Function Attrs: nounwind
declare dso_local i64 @lb(ptr) #0

; Function Attrs: nounwind
define dso_local i64 @lh(ptr %a) #0 {
  %LGV = load i1, ptr @G.2, align 1
  %A = alloca ptr, align 8
  store ptr poison, ptr %A, align 8
  %B = sdiv i1 false, %LGV
  %1 = getelementptr i16, ptr %a, i32 2
  %G = getelementptr bfloat, ptr %1, i8 16
  %2 = load i16, ptr %1, align 2
  %3 = sext i16 %2 to i64
  %4 = load volatile i16, ptr %a, align 2
  store ptr %G, ptr %A, align 8
  store i1 %B, ptr %1, align 1
  ret i64 %3
}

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
  %G = getelementptr ptr, ptr %a, i64 0
  %B = or i64 -1, 42
  %1 = getelementptr i1, ptr %a, i32 1
  %2 = load i1, ptr %1, align 1
  %3 = sext i1 %2 to i16
  %4 = getelementptr i1, ptr %a, i32 2
  %5 = load i1, ptr %4, align 1
  %6 = zext i1 %5 to i16
  %7 = add i16 %3, %6
  %8 = load volatile i1, ptr %a, align 1
  store i64 %B, ptr %4, align 4
  store ptr %G, ptr @G.3, align 8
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
define void @addi_fold_crash(i64 %arg) #0 {
bb:
  %C = icmp ule i64 %arg, 1
  %LGV = load i1, ptr @G.1, align 1
  store i1 %C, ptr @G.4, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  %tmp = alloca %struct.quux, align 8
  %tmp1 = getelementptr inbounds %struct.quux, ptr %tmp, i64 0, i32 1
  %tmp2 = getelementptr inbounds %struct.quux, ptr %tmp, i64 0, i32 1, i64 %arg
  store i8 0, ptr %tmp2, align 1
  call void @snork(ptr %tmp1)
  ret void

T:                                                ; preds = %bb
  br label %BB

F:                                                ; preds = %bb
  br label %BB
}

declare void @snork(ptr)

attributes #0 = { nounwind }
