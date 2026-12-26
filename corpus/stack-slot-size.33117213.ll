; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+zvkb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i1 false
@G.2 = global ptr poison
@G.3 = global i64 -1

declare void @callee129(i129)

declare void @callee160(i160)

declare void @callee161(i161)

; Function Attrs: nounwind
define i32 @caller129() #0 {
  %LGV = load i1, ptr @G, align 1
  %1 = alloca i32, align 4
  store i32 42, ptr %1, align 4
  call void @callee129(i129 0)
  %B = ashr i1 %LGV, true
  %2 = load i32, ptr %1, align 4
  store i1 %B, ptr @G.1, align 1
  ret i32 %2
}

; Function Attrs: nounwind
define i32 @caller160() #0 {
  call void @callee160(i160 0)
  %1 = alloca i32, align 4
  %2 = load i32, ptr %1, align 4
  %G = getelementptr ptr, ptr %1, i16 -1
  store ptr %G, ptr @G.2, align 8
  store i32 42, ptr %1, align 4
  ret i32 %2
}

; Function Attrs: nounwind
define i32 @caller161() #0 {
  %LGV2 = load i64, ptr @G.3, align 4
  %C1 = icmp sgt i32 -2147483648, 42
  %C3 = icmp ule <4 x i32> splat (i32 1), splat (i32 -2147483648)
  %1 = alloca i32, align 4
  store i32 42, ptr %1, align 4
  call void @callee161(i161 0)
  %2 = load i32, ptr %1, align 4
  store i1 %C1, ptr %1, align 1
  %C = icmp eq i64 -9223372036854775808, %LGV2
  store i1 %C, ptr poison, align 1
  store <4 x i1> %C3, ptr %1, align 1
  ret i32 %2
}

attributes #0 = { nounwind }
