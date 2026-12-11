; isel-diff-config: -mtriple=riscv64 -target-abi=lp64d -verify-machineinstrs -mattr=+v,+zbs -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <128 x i1> splat (i1 true)

; Function Attrs: nounwind
define i1 @extractelt_v1i1(ptr %x, i64 %idx) #0 {
  %a = load <1 x i8>, ptr %x, align 1
  %B = udiv <1 x i8> %a, splat (i8 1)
  %b = icmp eq <1 x i8> %a, %B
  %c = extractelement <1 x i1> %b, i64 %idx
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
define i1 @extractelt_v128i1(ptr %x, i64 %idx) #0 {
  %a = load <128 x i8>, ptr %x, align 128
  %b = icmp eq <128 x i8> %a, zeroinitializer
  %c = extractelement <128 x i1> %b, i64 %idx
  %B = mul i64 %idx, 1
  store i64 %B, ptr poison, align 4
  ret i1 %c
}

; Function Attrs: nounwind
define i1 @extractelt_v256i1(ptr %x, i64 %idx) #0 {
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %a = load <256 x i8>, ptr %x, align 256
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  %b = icmp eq <256 x i8> %a, zeroinitializer
  %c = extractelement <256 x i1> %b, i64 %idx
  ret i1 %c

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

; Function Attrs: nounwind
define i1 @extractelt_v1i1_idx0(ptr %x) #0 {
  %a = load <1 x i8>, ptr %x, align 1
  %G = getelementptr ptr, ptr %x, i128 0
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %c = extractelement <1 x i1> %b, i64 0
  store ptr %G, ptr poison, align 8
  ret i1 %c
}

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
define i1 @extractelt_v128i1_idx0(ptr %x) #0 {
  %LGV = load <128 x i1>, ptr @G, align 16
  %a = load <128 x i8>, ptr %x, align 128
  %b = icmp eq <128 x i8> %a, zeroinitializer
  %c = extractelement <128 x i1> %b, i64 0
  %C = icmp eq <128 x i1> %b, %LGV
  store <128 x i1> %C, ptr @G, align 16
  ret i1 %c
}

; Function Attrs: nounwind
define i1 @extractelt_v256i1_idx0(ptr %x) #0 {
  %a = load <256 x i8>, ptr %x, align 256
  %B = ashr <256 x i8> %a, splat (i8 1)
  %b = icmp eq <256 x i8> %a, zeroinitializer
  %c = extractelement <256 x i1> %b, i64 0
  store <256 x i8> %B, ptr poison, align 256
  ret i1 %c
}

attributes #0 = { nounwind }
