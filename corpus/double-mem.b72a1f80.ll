; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32d -mattr=+d -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = dso_local global double 0.000000e+00
@G.1 = global i1 true
@G.2 = global i128 42
@G.3 = global ptr poison

; Function Attrs: nounwind
define dso_local double @fld(ptr %a) #0 {
  %1 = load double, ptr %a, align 8
  %2 = getelementptr double, ptr %a, i32 3
  %L = load i1, ptr %2, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %T
  %3 = load double, ptr %2, align 8
  %4 = fadd double %1, %3
  ret double %4

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  %G = getelementptr double, ptr %2, i16 -1
  store ptr %G, ptr @G.3, align 8
  ret double +inf
}

; Function Attrs: nounwind
declare dso_local void @fsd(ptr, double, double) #0

; Function Attrs: nounwind
declare dso_local double @fld_fsd_global(double, double) #0

; Function Attrs: nounwind
define dso_local double @fld_fsd_constant(double %a) #0 {
  %1 = inttoptr i32 -559038737 to ptr
  %2 = load volatile double, ptr %1, align 8
  %3 = fadd double %a, %2
  store double %3, ptr %1, align 8
  %C = icmp sge i32 0, 0
  store i1 %C, ptr @G.1, align 1
  ret double %3
}

declare void @notdead(ptr)

; Function Attrs: nounwind
define dso_local double @fld_stack(double %a) #0 {
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %1 = alloca double, align 8
  %L = load i1, ptr %1, align 1
  call void @notdead(ptr %1)
  %L1 = load i1, ptr %A, align 1
  br i1 %L1, label %T, label %F

BB:                                               ; preds = %F, %T
  %2 = load double, ptr %1, align 8
  %3 = fadd double %2, %a
  ret double %3

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare dso_local void @fsd_stack(double, double) #0

; Function Attrs: noinline nounwind optnone
declare dso_local void @fsd_trunc(ptr, double) #1

define dso_local void @store_zero(ptr %a) {
  %A4 = alloca i1, align 1
  store i1 true, ptr %A4, align 1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i128, ptr @G.2, align 4
  switch i128 %LGV, label %SW_D [
    i128 17565979260842178813, label %SW_C
    i128 11013645553179217180, label %SW_C1
    i128 5796324313415773384, label %SW_C2
    i128 7831274840443864217, label %SW_C3
  ]

BB:                                               ; preds = %SW_C3, %SW_C2, %SW_C, %SW_D
  store double 0.000000e+00, ptr %a, align 8
  ret void

SW_D:                                             ; preds = %SW_D, %0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %SW_D, label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  ret void

SW_C2:                                            ; preds = %0
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %0
  %L5 = load i1, ptr %A4, align 1
  br i1 %L5, label %SW_C3, label %BB
}

attributes #0 = { nounwind }
attributes #1 = { noinline nounwind optnone }
