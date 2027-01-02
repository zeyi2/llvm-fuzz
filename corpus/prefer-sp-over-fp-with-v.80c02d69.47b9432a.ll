; isel-diff-config: -mtriple=riscv32 -frame-pointer=non-leaf -verify-machineinstrs -mattr=+v -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 -1
@G.1 = global i1 true
@G.2 = global i16 -1

declare void @use(ptr)

; Function Attrs: nounwind
define i32 @foo(i32 %a, i32 %b) #0 {
  %x = alloca i32, align 4
  %L = load i1, ptr %x, align 1
  %y = alloca i32, align 4
  store i32 %a, ptr %x, align 4
  %B = shl i32 %a, %b
  store i32 %b, ptr %y, align 4
  call void @use(ptr %x)
  %v1 = load i32, ptr %x, align 4
  %sum = add i32 %v1, %B
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F
  %LGV2 = load i16, ptr @G.2, align 2
  %B3 = or i16 0, %LGV2
  %B1 = sub i32 %b, %sum
  %LGV = load i32, ptr @G, align 4
  %C = icmp sgt i32 %a, %LGV
  store i1 %C, ptr @G.1, align 1
  store i32 %B1, ptr @G, align 4
  store i16 %B3, ptr @G.2, align 2
  ret i32 %sum

T:                                                ; preds = %0
  ret i32 %v1

F:                                                ; preds = %0
  %B2 = and i32 %a, %sum
  store i32 %B2, ptr %x, align 4
  br label %BB
}

attributes #0 = { nounwind }
