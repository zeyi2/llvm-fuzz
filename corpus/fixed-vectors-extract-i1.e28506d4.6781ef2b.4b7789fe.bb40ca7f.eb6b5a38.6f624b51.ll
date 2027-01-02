; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32d -verify-machineinstrs -mattr=+v,+zbs,+d,+zicond,+zba,+xtheadba -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i1 true
@G.2 = global float f0x7F7FFFFF
@G.3 = global i1 false
@G.4 = global float 4.200000e+01
@G.5 = global <8 x i8> splat (i8 -1)
@G.6 = global <1 x i1> splat (i1 true)
@G.7 = global i1 true
@G.8 = global ptr poison

; Function Attrs: nounwind
define i1 @extractelt_v1i1(ptr %x, i64 %idx) #0 {
  %A = alloca ptr, align 8
  %L = load <1 x i1>, ptr %A, align 1
  store ptr poison, ptr %A, align 8
  %LGV1 = load <1 x i1>, ptr @G.6, align 1
  %LGV = load float, ptr @G.2, align 4
  %a = load <1 x i8>, ptr %x, align 1
  %b = icmp eq <1 x i8> %a, zeroinitializer
  %C4 = icmp slt <1 x i1> %LGV1, %L
  %C1 = icmp slt i64 %idx, %idx
  %C2 = fcmp one float %LGV, %LGV
  %C3 = icmp ugt <1 x i1> %b, %C4
  %G = getelementptr <1 x i1>, ptr %x, i1 %C1
  %C6 = icmp slt i1 false, %C1
  %C = fcmp ule float 1.000000e+00, %LGV
  %c = extractelement <1 x i1> %b, i64 %idx
  store i1 %C, ptr @G.1, align 1
  store i1 %C2, ptr @G.3, align 1
  store <1 x i1> %C3, ptr @G.6, align 1
  %G4 = getelementptr i64, ptr %x, i8 -128
  store i1 %C1, ptr @G.7, align 1
  store ptr %G, ptr %A, align 8
  store ptr %G4, ptr @G.8, align 8
  store i1 %C6, ptr %G4, align 1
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
declare i1 @extractelt_v256i1(ptr, i64) #0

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
