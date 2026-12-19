; isel-diff-config: -mtriple=riscv64 --relocation-model=pic -verify-machineinstrs -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@global_ext = external global i32
@global_int = internal global i32 0
@G = global i1 true
@G.1 = global ptr poison
@G.2 = global i128 -170141183460469231731687303715884105728

declare void @func()

declare ptr @global_addr() #0

declare i32 @global_load() #0

declare void @global_store() #0

define ptr @global_int_addr() #0 {
  %LGV = load i1, ptr @G, align 1
  %B2 = ashr i1 %LGV, %LGV
  %B = and i1 %LGV, %B2
  store i1 %B, ptr @G, align 1
  ret ptr @global_int
}

define i32 @global_int_load() #0 {
  %A = alloca i1, align 1
  %L1 = load i128, ptr %A, align 4
  %G = getelementptr <2 x i64>, ptr %A, i128 %L1
  store i1 poison, ptr %A, align 1
  %load = load i32, ptr @global_int, align 4
  %C = icmp ult i32 %load, -2147483648
  store i1 %C, ptr %G, align 1
  store i128 %L1, ptr @G.2, align 4
  ret i32 %load
}

declare void @global_int_store() #0

declare ptr @func_addr() #0

attributes #0 = { "target-features"="+tagged-globals" }
