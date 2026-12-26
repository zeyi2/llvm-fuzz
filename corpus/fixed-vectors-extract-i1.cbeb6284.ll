; isel-diff-config: -mtriple=riscv64 -target-abi=lp64d -verify-machineinstrs -mattr=+v -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 32767
@G.1 = global i1 true
@G.2 = global <8 x i8> splat (i8 16)
@G.3 = global ptr poison

; Function Attrs: nounwind
define i1 @extractelt_v1i1(ptr %x, i64 %idx) #0 {
  %G = getelementptr <4 x float>, ptr %x, i8 16
  %a = load <1 x i8>, ptr %G, align 1
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %c = extractelement <1 x i1> %b, i64 %idx
  ret i1 %c
}

; Function Attrs: nounwind
define i1 @extractelt_v2i1(ptr %x, i64 %idx) #0 {
  %A5 = alloca i1, align 1
  store i1 true, ptr %A5, align 1
  %A = alloca i8, align 1
  store i8 -128, ptr %A, align 1
  %a = load <2 x i8>, ptr %x, align 2
  %b = icmp eq <2 x i8> %a, zeroinitializer
  %L = load i8, ptr %A, align 1
  switch i8 %L, label %SW_D [
    i8 -21, label %SW_C
    i8 -128, label %SW_C1
    i8 -6, label %SW_C2
    i8 127, label %SW_C3
  ]

BB:                                               ; preds = %SW_C3, %SW_C2, %SW_C1, %SW_C, %SW_D
  %c = extractelement <2 x i1> %b, i64 %idx
  ret i1 %c

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %SW_C1, %0
  %LGV = load i1, ptr @G.1, align 1
  br i1 %LGV, label %SW_C1, label %BB

SW_C2:                                            ; preds = %SW_C2, %0
  %LGV4 = load i1, ptr @G.1, align 1
  %L6 = load i1, ptr %A5, align 1
  br i1 %L6, label %BB, label %SW_C2

SW_C3:                                            ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare i1 @extractelt_v4i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v8i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v16i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v32i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v128i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v256i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v1i1_idx0(ptr) #0

; Function Attrs: nounwind
define i1 @extractelt_v2i1_idx0(ptr %x) #0 {
  %a = load <2 x i8>, ptr %x, align 2
  %b = icmp eq <2 x i8> %a, zeroinitializer
  %c = extractelement <2 x i1> %b, i64 0
  %G = getelementptr ptr, ptr %x, i128 170141183460469231731687303715884105727
  store ptr %G, ptr @G.3, align 8
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v4i1_idx0(ptr) #0

; Function Attrs: nounwind
define i1 @extractelt_v8i1_idx0(ptr %x) #0 {
  %a = load <8 x i8>, ptr %x, align 8
  %B = lshr <8 x i8> %a, %a
  %b = icmp eq <8 x i8> %a, zeroinitializer
  %c = extractelement <8 x i1> %b, i64 0
  store <8 x i8> %B, ptr @G.2, align 8
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v16i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v32i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1_idx0(ptr) #0

; Function Attrs: nounwind
define i1 @extractelt_v128i1_idx0(ptr %x) #0 {
  %B = and i16 42, 32767
  %C = icmp sgt i1 false, true
  store i16 %B, ptr @G, align 2
  ret i1 %C
}

; Function Attrs: nounwind
declare i1 @extractelt_v256i1_idx0(ptr) #0

attributes #0 = { nounwind }
