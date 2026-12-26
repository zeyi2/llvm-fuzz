; isel-diff-config: -mtriple=riscv64 -mattr=+m,+zve32x -O0 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 42
@G.1 = global i128 -170141183460469231731687303715884105728

; Function Attrs: nounwind
define void @snippet1_i8(ptr %ret, ptr %a) #0 {
  %1 = getelementptr i8, ptr %a, i32 2
  %L = load i1, ptr %1, align 1
  %2 = load i16, ptr %a, align 2
  %3 = load i8, ptr %1, align 1
  %4 = and i16 %2, 255
  %5 = mul nuw i16 %4, 183
  %6 = lshr i16 %5, 8
  %7 = add nsw i16 %6, -91
  %8 = zext i8 %3 to i16
  br i1 %L, label %T, label %F

BB:                                               ; preds = %T
  %LGV = load i128, ptr @G.1, align 4
  %9 = sub nsw i16 %8, %7
  %10 = icmp ugt i16 %9, 255
  %11 = trunc nuw i16 %9 to i8
  %12 = icmp sgt i16 %9, -1
  %13 = sext i1 %12 to i8
  %14 = select i1 %10, i8 %13, i8 %11
  store i8 %14, ptr %ret, align 1
  switch i128 %LGV, label %SW_D [
    i128 6687874215819386709, label %SW_C
    i128 17563109409769249767, label %SW_C2
    i128 10873738921951374944, label %SW_C3
    i128 12923156173232326610, label %SW_C4
    i128 14411973091404195711, label %SW_C5
    i128 14880171087412271113, label %SW_C6
    i128 17909337804745532151, label %SW_C7
  ]

BB1:                                              ; preds = %SW_C6, %SW_C5, %SW_C4, %SW_C3, %SW_C2, %SW_D
  ret void

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  ret void

SW_D:                                             ; preds = %BB
  br label %BB1

SW_C:                                             ; preds = %BB
  ret void

SW_C2:                                            ; preds = %SW_C2, %BB
  br i1 %L, label %BB1, label %SW_C2

SW_C3:                                            ; preds = %BB
  br label %BB1

SW_C4:                                            ; preds = %BB
  br label %BB1

SW_C5:                                            ; preds = %SW_C5, %BB
  br i1 %L, label %SW_C5, label %BB1

SW_C6:                                            ; preds = %BB
  br label %BB1

SW_C7:                                            ; preds = %BB
  ret void
}

; Function Attrs: nounwind
define void @snippet2_i8(i8 zeroext %x, i8 zeroext %y, ptr %p, ptr %q) #0 {
  %A = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A, align 1
  %1 = zext i8 %x to i16
  %B = shl i16 %1, 256
  %2 = mul nuw i16 %1, 183
  %3 = lshr i16 %2, 8
  %4 = add nsw i16 %3, -91
  store i16 %4, ptr %p, align 2
  %G = getelementptr i128, ptr %p, i128 -1
  %L = load <4 x i32>, ptr %G, align 16
  %5 = zext i8 %y to i16
  %C = icmp sle <4 x i32> %L, splat (i32 -2147483648)
  %6 = sub nsw i16 %5, %4
  %7 = icmp ugt i16 %6, 255
  %8 = trunc nuw i16 %6 to i8
  %9 = icmp sgt i16 %6, -1
  %10 = sext i1 %9 to i8
  %11 = select i1 %7, i8 %10, i8 %8
  store i8 %11, ptr %q, align 1
  store i16 %B, ptr poison, align 2
  store ptr %G, ptr poison, align 8
  store i16 %4, ptr %G, align 2
  store <4 x i1> %C, ptr %A, align 1
  ret void
}

attributes #0 = { nounwind }
