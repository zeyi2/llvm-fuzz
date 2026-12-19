; isel-diff-config: -mtriple=riscv32 -relocation-model=pic -O0 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@preemptable_var = global i32 42
@dsolocal_var = dso_local global i32 42
@weak_dsolocal_var = weak dso_local global i32 42
@hidden_var = hidden global i32 42
@protected_var = protected global i32 42
@G = global <2 x i64> zeroinitializer
@G.1 = global i128 -1
@G.2 = global ptr poison
@G.3 = global i1 true
@G.4 = global i1 true
@G.5 = global i64 9223372036854775807
@G.6 = global i1 true

; Function Attrs: nounwind
declare ptr @get_preemptable_var() #0

; Function Attrs: nounwind
define ptr @get_dsolocal_var() #0 {
  %B = add i1 true, false
  store i1 %B, ptr @G.4, align 1
  ret ptr @dsolocal_var
}

; Function Attrs: nounwind
define ptr @get_weak_dsolocal_var() #0 {
  %LGV = load i1, ptr @G.6, align 1
  %C = icmp sle i1 false, true
  store i1 %C, ptr @G.4, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  ret ptr @weak_dsolocal_var

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare ptr @get_hidden_var() #0

; Function Attrs: nounwind
declare ptr @get_protected_var() #0

; Function Attrs: nounwind
define ptr @preemptable_func() #0 {
  %A11 = alloca i1, align 1
  store i1 true, ptr %A11, align 1
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i128, ptr @G.1, align 4
  switch i128 %LGV, label %SW_D [
    i128 13490345079550492469, label %SW_C
    i128 15176345638378809755, label %SW_C1
    i128 18428106883924418960, label %SW_C2
    i128 4192506847897123005, label %SW_C3
    i128 7866928437451271598, label %SW_C4
    i128 5322779374908802207, label %SW_C5
    i128 14329994023025096400, label %SW_C6
  ]

BB:                                               ; preds = %SW_C6, %SW_C5, %SW_C4, %SW_C3, %SW_C1, %SW_C
  %B = and <2 x i64> splat (i64 -1), splat (i64 42)
  store <2 x i64> %B, ptr @G, align 16
  ret ptr @preemptable_func

SW_D:                                             ; preds = %0
  %LGV7 = load ptr, ptr @G.2, align 8
  ret ptr %LGV7

SW_C:                                             ; preds = %SW_C, %0
  %LGV8 = load i1, ptr @G.3, align 1
  br i1 %LGV8, label %SW_C, label %BB

SW_C1:                                            ; preds = %0
  br label %BB

SW_C2:                                            ; preds = %0
  %LGV9 = load ptr, ptr @G.2, align 8
  ret ptr poison

SW_C3:                                            ; preds = %SW_C3, %0
  %LGV10 = load i1, ptr @G.4, align 1
  br i1 %LGV10, label %SW_C3, label %BB

SW_C4:                                            ; preds = %0
  br label %BB

SW_C5:                                            ; preds = %SW_C5, %0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %BB, label %SW_C5

SW_C6:                                            ; preds = %SW_C6, %0
  %L12 = load i1, ptr %A11, align 1
  br i1 %L12, label %SW_C6, label %BB
}

; Function Attrs: nounwind
define dso_local ptr @dsolocal_func() #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load i64, ptr @G.5, align 4
  %C = icmp ule i64 0, %LGV1
  store i1 %C, ptr %A, align 1
  ret ptr @dsolocal_func
}

; Function Attrs: nounwind
define weak dso_local ptr @weak_dsolocal_func() #0 {
  %B = xor i1 true, false
  store i1 %B, ptr poison, align 1
  ret ptr @weak_dsolocal_func
}

; Function Attrs: nounwind
declare dso_local void @call_dsolocal_func() #0

attributes #0 = { nounwind }
