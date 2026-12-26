; isel-diff-config: -mtriple=riscv64 -mattr=+m,+zve64d,+d -O1 -code-model=small -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 1
@G.1 = global i64 0
@G.2 = global ptr poison

; Function Attrs: nounwind
define void @snippet1_i8(ptr %ret, ptr %a) #0 {
  %LGV1 = load i64, ptr @G.1, align 4
  %1 = getelementptr i8, ptr %a, i32 2
  %L = load i1, ptr %1, align 1
  %2 = load i16, ptr %a, align 2
  %B3 = udiv i64 %LGV1, %LGV1
  %3 = load i8, ptr %1, align 1
  %4 = and i16 %2, 255
  store i64 %B3, ptr @G.1, align 4
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  %5 = mul nuw i16 %4, 183
  %B = sdiv i16 %5, %5
  %6 = lshr i16 %5, 8
  %7 = add nsw i16 %6, -91
  %8 = zext i8 %3 to i16
  %G = getelementptr i16, ptr %ret, i64 %LGV1
  %L4 = load i16, ptr %G, align 2
  %9 = sub nsw i16 %8, %7
  %10 = icmp ugt i16 %9, 255
  %11 = trunc nuw i16 %9 to i8
  %B5 = or i16 %B, %L4
  %12 = icmp sgt i16 %B5, -1
  %13 = sext i1 %12 to i8
  %14 = select i1 %10, i8 %11, i8 %13
  store i8 %14, ptr %ret, align 1
  store ptr %G, ptr @G.2, align 8
  store i16 %B, ptr %G, align 2
  ret void

T:                                                ; preds = %0
  %G2 = getelementptr i16, ptr %ret, i16 %4
  store ptr %G2, ptr %1, align 8
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare void @snippet2_i8(i8 zeroext, i8 zeroext, ptr, ptr) #0

attributes #0 = { nounwind }
