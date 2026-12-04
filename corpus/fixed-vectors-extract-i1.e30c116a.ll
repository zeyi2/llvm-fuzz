; isel-diff-config: -mtriple=riscv64 -target-abi=lp64d -verify-machineinstrs -mattr=+v -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global float +inf
@G.2 = global i32 1
@G.3 = global i1 true
@G.4 = global i64 0

; Function Attrs: nounwind
define i1 @extractelt_v1i1(ptr %x, i64 %idx) #0 {
  %a = load <1 x i8>, ptr %x, align 1
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %c = extractelement <1 x i1> %b, i64 %idx
  br label %BB

BB:                                               ; preds = %0
  %B = add i64 %idx, 9223372036854775807
  store i64 %B, ptr @G.4, align 4
  ret i1 %c
}

; Function Attrs: nounwind
define i1 @extractelt_v2i1(ptr %x, i64 %idx) #0 {
  %LGV = load float, ptr @G.1, align 4
  %C = fcmp ugt float 1.401300e-45, %LGV
  %a = load <2 x i8>, ptr %x, align 2
  %b = icmp eq <2 x i8> %a, zeroinitializer
  %c = extractelement <2 x i1> %b, i64 %idx
  store i1 %C, ptr @G, align 1
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v4i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v8i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v16i1(ptr %x, i64 %idx) #0 {
  %C = icmp sgt i64 %idx, 42
  %a = load <16 x i8>, ptr %x, align 16
  %b = icmp eq <16 x i8> %a, zeroinitializer
  %c = extractelement <16 x i1> %b, i64 %idx
  store i1 %C, ptr poison, align 1
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v32i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v128i1(ptr %x, i64 %idx) #0 {
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i32, ptr @G.2, align 4
  %a = load <128 x i8>, ptr %x, align 128
  switch i32 %LGV, label %SW_D [
    i32 -1003213058, label %SW_C
    i32 -685063250, label %SW_C1
    i32 -2006860921, label %SW_C2
    i32 223278948, label %SW_C3
    i32 -1702215113, label %SW_C4
    i32 824474529, label %SW_C5
    i32 1893552219, label %SW_C6
    i32 -2139249571, label %SW_C7
  ]

BB:                                               ; preds = %SW_C7, %SW_C6, %SW_C5, %SW_C4, %SW_C2, %SW_C
  %b = icmp eq <128 x i8> %a, zeroinitializer
  %c = extractelement <128 x i1> %b, i64 %idx
  ret i1 %c

SW_D:                                             ; preds = %0
  %LGV8 = load i1, ptr @G, align 1
  ret i1 false

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  ret i1 true

SW_C2:                                            ; preds = %0
  br label %BB

SW_C3:                                            ; preds = %0
  %LGV9 = load i1, ptr @G.3, align 1
  ret i1 %LGV9

SW_C4:                                            ; preds = %SW_C4, %0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %SW_C4, label %BB

SW_C5:                                            ; preds = %0
  br label %BB

SW_C6:                                            ; preds = %0
  br label %BB

SW_C7:                                            ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare i1 @extractelt_v256i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v1i1_idx0(ptr %x) #0 {
  %A8 = alloca i1, align 1
  store i1 false, ptr %A8, align 1
  %A6 = alloca i1, align 1
  store i1 false, ptr %A6, align 1
  %A = alloca i128, align 8
  store i128 0, ptr %A, align 4
  %a = load <1 x i8>, ptr %x, align 1
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %L = load i128, ptr %A, align 4
  switch i128 %L, label %SW_D [
    i128 8053804159751276714, label %SW_C
    i128 9865606057211205433, label %SW_C1
    i128 16292778050839214368, label %SW_C2
    i128 3399248933606781952, label %SW_C3
    i128 13948099323764411876, label %SW_C4
    i128 2625126329912684619, label %SW_C5
  ]

BB:                                               ; preds = %SW_C5, %SW_C4, %SW_C3, %SW_C2, %SW_C
  %c = extractelement <1 x i1> %b, i64 0
  ret i1 %c

SW_D:                                             ; preds = %0
  ret i1 true

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  ret i1 false

SW_C2:                                            ; preds = %SW_C2, %0
  %L7 = load i1, ptr %A6, align 1
  br i1 %L7, label %BB, label %SW_C2

SW_C3:                                            ; preds = %SW_C3, %0
  %L9 = load i1, ptr %A8, align 1
  br i1 %L9, label %SW_C3, label %BB

SW_C4:                                            ; preds = %SW_C4, %0
  %LGV = load i1, ptr @G, align 1
  br i1 %LGV, label %BB, label %SW_C4

SW_C5:                                            ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare i1 @extractelt_v2i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v4i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v8i1_idx0(ptr) #0

; Function Attrs: nounwind
define i1 @extractelt_v16i1_idx0(ptr %x) #0 {
  %a = load <16 x i8>, ptr %x, align 16
  %b = icmp eq <16 x i8> %a, zeroinitializer
  %G = getelementptr <16 x i8>, ptr %x, i64 1
  %c = extractelement <16 x i1> %b, i64 0
  store ptr %G, ptr poison, align 8
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v32i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v128i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v256i1_idx0(ptr) #0

attributes #0 = { nounwind }
