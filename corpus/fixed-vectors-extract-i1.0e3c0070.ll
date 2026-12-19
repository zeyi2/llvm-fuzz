; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32d -verify-machineinstrs -mattr=+v,+zbs -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i1 true

; Function Attrs: nounwind
define i1 @extractelt_v1i1(ptr %x, i64 %idx) #0 {
  %A3 = alloca i1, align 1
  store i1 true, ptr %A3, align 1
  %A = alloca i8, align 1
  store i8 0, ptr %A, align 1
  %a = load <1 x i8>, ptr %x, align 1
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %L = load i8, ptr %A, align 1
  switch i8 %L, label %SW_D [
    i8 -57, label %SW_C
    i8 -61, label %SW_C1
    i8 -74, label %SW_C2
  ]

BB:                                               ; preds = %SW_C2, %SW_C, %SW_D
  %c = extractelement <1 x i1> %b, i64 %idx
  ret i1 %c

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  %LGV = load i1, ptr @G.1, align 1
  br i1 %LGV, label %SW_C, label %BB

SW_C1:                                            ; preds = %0
  ret i1 false

SW_C2:                                            ; preds = %SW_C2, %0
  %L4 = load i1, ptr %A3, align 1
  br i1 %L4, label %BB, label %SW_C2
}

; Function Attrs: nounwind
declare i1 @extractelt_v2i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v4i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v8i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v16i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v32i1(ptr %x, i64 %idx) #0 {
  %G = getelementptr i64, ptr %x, i64 %idx
  %a = load <32 x i8>, ptr %G, align 32
  %b = icmp eq <32 x i8> %a, zeroinitializer
  %c = extractelement <32 x i1> %b, i64 %idx
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v64i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v128i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v256i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v1i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v2i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v4i1_idx0(ptr) #0

; Function Attrs: nounwind
define i1 @extractelt_v8i1_idx0(ptr %x) #0 {
  %a = load <8 x i8>, ptr %x, align 8
  %b = icmp eq <8 x i8> %a, zeroinitializer
  %c = extractelement <8 x i1> %b, i64 0
  %B = and i1 %c, %c
  store i1 %B, ptr @G, align 1
  ret i1 %c
}

; Function Attrs: nounwind
declare i1 @extractelt_v16i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v32i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v128i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v256i1_idx0(ptr) #0

attributes #0 = { nounwind }
