; isel-diff-config: -mtriple=riscv32 -frame-pointer=non-leaf -verify-machineinstrs -mattr=+zfhmin -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 -1
@G.1 = global i1 true
@G.2 = global i16 -1
@G.3 = global i32 0

declare void @use(ptr)

; Function Attrs: nounwind
define i32 @foo(i32 %a, i32 %b) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %x = alloca i32, align 4
  %L8 = load half, ptr %x, align 2
  %L = load i1, ptr %x, align 1
  %y = alloca i32, align 4
  store i32 %a, ptr %x, align 4
  %C10 = fcmp uge half %L8, 1.000000e+00
  %B = shl nsw i32 %a, %b
  store i32 %b, ptr %y, align 4
  %B2 = ashr i32 %a, %a
  call void @use(ptr %x)
  %v1 = load i32, ptr %x, align 4
  %sum = add i32 %B2, %B
  store i1 %C10, ptr @G.1, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F
  %LGV2 = load i16, ptr @G.2, align 2
  %B3 = or i16 0, %LGV2
  %B1 = sub i32 %b, %sum
  %LGV = load i32, ptr @G, align 4
  %B5 = xor i32 %sum, %B1
  %C = icmp sgt i32 %a, %LGV
  store i1 %C, ptr @G.1, align 1
  store i32 %B1, ptr @G, align 4
  store i16 %B3, ptr @G.2, align 2
  store i32 %B5, ptr @G.3, align 4
  ret i32 %sum

T:                                                ; preds = %0
  %C1 = icmp sge i32 65536, %sum
  %C5 = icmp ult i32 %b, %B2
  store i1 %C1, ptr %x, align 1
  store i1 %C5, ptr %A, align 1
  %B7 = urem i16 0, 256
  store i16 %B7, ptr @G.2, align 2
  ret i32 %v1

F:                                                ; preds = %0
  %B4 = udiv i1 false, true
  store i1 %B4, ptr %A, align 1
  br label %BB
}

attributes #0 = { nounwind }
