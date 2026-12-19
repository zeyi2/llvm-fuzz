; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zve32x,+zbkb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@eg = external global [4000 x i32], align 4
@ewg = extern_weak global [4000 x i32], align 4
@_ZN5repro9MY_BUFFER17hb0f674501d5980a6E = external global <{ [16 x i8] }>
@G = global double +qnan
@G.1 = global i16 0
@G.2 = global i32 42
@G.3 = global i32 0
@G.4 = global i1 true

; Function Attrs: nounwind
declare void @constraint_m_1(ptr) #0

; Function Attrs: nounwind
declare i32 @constraint_m_2(ptr) #0

; Function Attrs: nounwind
declare i32 @constraint_m_with_offset(ptr) #0

; Function Attrs: nounwind
declare void @constraint_m_with_global_1() #0

; Function Attrs: nounwind
declare void @constraint_m_with_global_2() #0

; Function Attrs: nounwind
declare void @constraint_m_with_global_3() #0

; Function Attrs: nounwind
declare void @constraint_m_with_extern_weak_global_1() #0

; Function Attrs: nounwind
declare void @constraint_m_with_extern_weak_global_2() #0

; Function Attrs: nounwind
declare void @constraint_m_with_extern_weak_global_3() #0

; Function Attrs: nounwind
declare void @constraint_m_with_local_1() #0

; Function Attrs: nounwind
declare void @constraint_m_with_local_2() #0

; Function Attrs: nounwind
declare void @constraint_m_with_local_3() #0

; Function Attrs: nounwind
define void @constraint_m_with_multi_operands() #0 {
  %LGV = load i16, ptr @G.1, align 2
  %E = extractelement <vscale x 2 x i32> splat (i32 65536), i16 %LGV
  call void asm "sw zero, $0; sw zero, $1", "=*m,=*m"(ptr elementtype(i32) @eg, ptr elementtype(i32) @eg)
  store i32 %E, ptr @G.2, align 4
  ret void
}

; Function Attrs: nounwind
declare void @constraint_m_with_multi_asm() #0

declare i32 @constraint_m_with_callbr_multi_operands(i32)

declare i32 @constraint_m_with_multi_callbr_asm(i32)

; Function Attrs: nounwind
declare void @constraint_o_1(ptr) #0

; Function Attrs: nounwind
declare i32 @constraint_o_2(ptr) #0

; Function Attrs: nounwind
declare i32 @constraint_o_with_offset(ptr) #0

; Function Attrs: nounwind
declare void @constraint_o_with_global_1() #0

; Function Attrs: nounwind
declare void @constraint_o_with_global_2() #0

; Function Attrs: nounwind
declare void @constraint_o_with_global_3() #0

; Function Attrs: nounwind
declare void @constraint_o_with_extern_weak_global_1() #0

; Function Attrs: nounwind
declare void @constraint_o_with_extern_weak_global_2() #0

; Function Attrs: nounwind
declare void @constraint_o_with_extern_weak_global_3() #0

; Function Attrs: nounwind
define void @constraint_o_with_multi_asm() #0 {
  %A = alloca <4 x i32>, align 16
  store <4 x i32> poison, ptr %A, align 16
  %B = sdiv <4 x i32> splat (i32 42), zeroinitializer
  call void asm "sw zero, $0", "=*o"(ptr elementtype(i32) @eg)
  call void asm "sw zero, $0", "=*o"(ptr elementtype(i32) @eg)
  store <4 x i32> %B, ptr %A, align 16
  ret void
}

declare i32 @constraint_o_with_callbr_multi_operands(i32)

declare i32 @constraint_o_with_multi_callbr_asm(i32)

; Function Attrs: nounwind
declare void @constraint_o_with_local_1() #0

; Function Attrs: nounwind
declare void @constraint_o_with_local_2() #0

; Function Attrs: nounwind
declare void @constraint_o_with_local_3() #0

; Function Attrs: nounwind
define void @constraint_A(ptr %a) #0 {
  %LGV1 = load double, ptr @G, align 8
  tail call void asm sideeffect "sb s0, $0", "*A"(ptr elementtype(i8) %a)
  tail call void asm sideeffect "lb s1, $0", "*A"(ptr elementtype(i8) %a)
  %C = fcmp olt double 4.940660e-324, %LGV1
  store i1 %C, ptr poison, align 1
  ret void
}

; Function Attrs: nounwind
declare i32 @constraint_A_with_offset(ptr) #0

; Function Attrs: nounwind
declare void @constraint_A_with_global_1() #0

; Function Attrs: nounwind
declare void @constraint_A_with_global_2() #0

; Function Attrs: nounwind
declare void @constraint_A_with_global_3() #0

; Function Attrs: nounwind
declare void @constraint_A_with_extern_weak_global_1() #0

; Function Attrs: nounwind
declare void @constraint_A_with_extern_weak_global_2() #0

; Function Attrs: nounwind
declare void @constraint_A_with_extern_weak_global_3() #0

; Function Attrs: nounwind
define void @constraint_A_with_multi_asm() #0 {
  %A8 = alloca i1, align 1
  store i1 false, ptr %A8, align 1
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i32, ptr @G.3, align 4
  switch i32 %LGV, label %SW_D [
    i32 -1004481030, label %SW_C
    i32 408861201, label %SW_C1
    i32 -503631565, label %SW_C2
    i32 -551650353, label %SW_C3
    i32 -572433495, label %SW_C4
    i32 -2065796821, label %SW_C5
    i32 1740738413, label %SW_C6
    i32 -1665276450, label %SW_C7
  ]

BB:                                               ; preds = %SW_C7, %SW_C6, %SW_C4, %SW_C3
  call void asm "sw zero, $0", "=*A"(ptr elementtype(i32) @eg)
  call void asm "sw zero, $0", "=*A"(ptr elementtype(i32) @eg)
  ret void

SW_D:                                             ; preds = %0
  ret void

SW_C:                                             ; preds = %0
  ret void

SW_C1:                                            ; preds = %0
  ret void

SW_C2:                                            ; preds = %0
  ret void

SW_C3:                                            ; preds = %SW_C3, %0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %SW_C3, label %BB

SW_C4:                                            ; preds = %SW_C4, %0
  %L9 = load i1, ptr %A8, align 1
  br i1 %L9, label %SW_C4, label %BB

SW_C5:                                            ; preds = %0
  ret void

SW_C6:                                            ; preds = %0
  br label %BB

SW_C7:                                            ; preds = %SW_C7, %0
  %LGV10 = load i1, ptr @G.4, align 1
  br i1 %LGV10, label %SW_C7, label %BB
}

declare i32 @constraint_A_with_callbr_multi_operands(i32)

declare i32 @constraint_A_with_multi_callbr_asm(i32)

; Function Attrs: nounwind
declare void @constraint_A_with_local_1() #0

; Function Attrs: nounwind
declare void @constraint_A_with_local_2() #0

; Function Attrs: nounwind
declare void @constraint_A_with_local_3() #0

declare void @should_not_fold()

attributes #0 = { nounwind }
