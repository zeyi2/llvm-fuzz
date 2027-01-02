; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+c -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@g_0 = dso_local global i64 0
@g_1 = dso_local global i64 0, align 1
@g_2 = dso_local global i64 0, align 2
@g_4 = dso_local global i64 0, align 4
@g_8 = dso_local global i64 0, align 8
@g_16 = dso_local global i64 0, align 16
@g_4_i32 = global i32 0, align 4
@ga = dso_local local_unnamed_addr global [2 x i32] zeroinitializer, align 4
@ga_8 = dso_local local_unnamed_addr global [2 x i64] zeroinitializer, align 8
@ga_16 = dso_local local_unnamed_addr global [2 x i64] zeroinitializer, align 16
@tl_4 = dso_local thread_local global i64 0, align 4
@tl_8 = dso_local thread_local global i64 0, align 8
@g = external dso_local global [100 x [100 x i8]]
@ki_end = external dso_local global [0 x i8], align 1
@G = global i32 2147483647
@G.1 = global <2 x i64> splat (i64 4294967296)

; Function Attrs: nounwind
declare dso_local i64 @load_g_0() #0

; Function Attrs: nounwind
declare dso_local i64 @load_g_1() #0

; Function Attrs: nounwind
declare dso_local i64 @load_g_2() #0

; Function Attrs: nounwind
declare dso_local i64 @load_g_4() #0

; Function Attrs: nounwind
declare dso_local i64 @load_g_8() #0

; Function Attrs: nounwind
declare dso_local i64 @load_g_16() #0

; Function Attrs: nounwind
declare dso_local void @store_g_4() #0

; Function Attrs: nounwind
define dso_local void @store_g_8() #0 {
entry:
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i32, ptr @G, align 4
  switch i32 %LGV, label %SW_D [
    i32 -1715769617, label %SW_C
    i32 -582771254, label %SW_C1
    i32 -590631977, label %SW_C2
  ]

BB:                                               ; preds = %SW_C2, %SW_C1, %SW_C
  store i64 0, ptr @g_8, align 4
  ret void

SW_D:                                             ; preds = %entry
  ret void

SW_C:                                             ; preds = %entry
  br label %BB

SW_C1:                                            ; preds = %SW_C1, %entry
  %L = load i1, ptr %A, align 1
  br i1 %L, label %BB, label %SW_C1

SW_C2:                                            ; preds = %entry
  br label %BB
}

; Function Attrs: nounwind
declare dso_local void @inc_g_i32() #0

declare dso_local i32 @load_ga() local_unnamed_addr

; Function Attrs: nounwind
declare dso_local i64 @load_ga_8() #0

; Function Attrs: nounwind
declare dso_local i64 @load_ga_16() #0

; Function Attrs: nounwind
define dso_local ptr @load_ba_1() #0 {
entry:
  %B = urem <2 x i64> splat (i64 -9223372036854775808), zeroinitializer
  store <2 x i64> %B, ptr @G.1, align 16
  br label %label

label:                                            ; preds = %entry
  %0 = load ptr, ptr blockaddress(@load_ba_1, %label), align 8
  ret ptr %0
}

; Function Attrs: nounwind
declare dso_local ptr @load_ba_2() #0

; Function Attrs: nounwind
declare dso_local i64 @load_tl_4() #0

; Function Attrs: nounwind
declare dso_local i64 @load_tl_8() #0

; Function Attrs: nounwind
declare dso_local i64 @load_const_ok() #0

; Function Attrs: nounwind
declare dso_local i64 @load_cost_overflow() #0

; Function Attrs: nounwind
declare dso_local i32 @load_const_medium() #0

; Function Attrs: nounwind
declare dso_local i32 @load_const_large() #0

; Function Attrs: nounwind
declare i64 @fold_addi_from_different_bb(i64, i64, ptr) #0

declare void @f(ptr)

declare i32 @crash()

; Function Attrs: nounwind
declare i1 @pr134525() #0

attributes #0 = { nounwind }
