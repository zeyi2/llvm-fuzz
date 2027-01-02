; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32d -verify-machineinstrs -mattr=+v,+zvfh -O3 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 0
@G.1 = global i16 1
@G.2 = global i32 65536
@G.3 = global i1 true
@G.4 = global <2 x i64> splat (i64 9223372036854775807)
@G.5 = global ptr poison

; Function Attrs: nounwind
define i1 @extractelt_v1i1(ptr %x, i64 %idx) #0 {
  %LGV1 = load i32, ptr @G.2, align 4
  %a = load <1 x i8>, ptr %x, align 1
  %A = alloca i32, align 4
  %LGV = load i16, ptr @G.1, align 2
  %B = or i16 %LGV, -32768
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %G = getelementptr <1 x i1>, ptr %A, i16 %B
  store i32 poison, ptr %A, align 4
  %B3 = xor i32 %LGV1, 2147483647
  %c = extractelement <1 x i1> %b, i64 %idx
  store i32 %B3, ptr %A, align 4
  store i16 %B, ptr @G.1, align 2
  store ptr %G, ptr @G.5, align 8
  ret i1 %c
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
declare i1 @extractelt_v32i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v64i1(ptr, i64) #0

; Function Attrs: nounwind
declare i1 @extractelt_v128i1(ptr, i64) #0

; Function Attrs: nounwind
define i1 @extractelt_v256i1(ptr %x, i64 %idx) #0 {
  %A10 = alloca i1, align 1
  store i1 false, ptr %A10, align 1
  %A8 = alloca i1, align 1
  store i1 true, ptr %A8, align 1
  %A = alloca <4 x i32>, align 16
  %L = load i32, ptr %A, align 4
  store <4 x i32> poison, ptr %A, align 16
  %a = load <256 x i8>, ptr %x, align 256
  %b = icmp eq <256 x i8> %a, zeroinitializer
  %B = add <4 x i32> splat (i32 2147483647), splat (i32 65536)
  %c = extractelement <256 x i1> %b, i64 %idx
  store <4 x i32> %B, ptr %A, align 16
  switch i32 %L, label %SW_D [
    i32 1688902666, label %SW_C
    i32 210556637, label %SW_C1
    i32 -1579614319, label %SW_C2
    i32 -2059808003, label %SW_C3
    i32 -1957220726, label %SW_C4
    i32 1733126181, label %SW_C5
    i32 -1626743701, label %SW_C6
    i32 -1883184262, label %SW_C7
  ]

BB:                                               ; preds = %SW_C7, %SW_C6, %SW_C5, %SW_C4, %SW_C3, %SW_C2, %SW_C1, %SW_D
  ret i1 %c

SW_D:                                             ; preds = %SW_D, %0
  %L9 = load i1, ptr %A8, align 1
  br i1 %L9, label %SW_D, label %BB

SW_C:                                             ; preds = %0
  %LGV = load i1, ptr @G.3, align 1
  ret i1 %LGV

SW_C1:                                            ; preds = %SW_C1, %0
  br i1 %c, label %BB, label %SW_C1

SW_C2:                                            ; preds = %0
  br label %BB

SW_C3:                                            ; preds = %0
  br label %BB

SW_C4:                                            ; preds = %SW_C4, %0
  %LGV12 = load <2 x i64>, ptr @G.4, align 16
  %L11 = load i1, ptr %A10, align 1
  %B13 = mul <2 x i64> splat (i64 -9223372036854775808), %LGV12
  store <2 x i64> %B13, ptr %A10, align 16
  br i1 %L11, label %BB, label %SW_C4

SW_C5:                                            ; preds = %0
  %G = getelementptr <4 x i32>, ptr %x, i32 1
  store ptr %G, ptr %A10, align 8
  br label %BB

SW_C6:                                            ; preds = %0
  br label %BB

SW_C7:                                            ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
declare i1 @extractelt_v1i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v2i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v4i1_idx0(ptr) #0

; Function Attrs: nounwind
declare i1 @extractelt_v8i1_idx0(ptr) #0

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
