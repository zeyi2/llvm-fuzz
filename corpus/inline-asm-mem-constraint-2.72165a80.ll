; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -no-integrated-as -mattr=+zcb,+zve32x -O3 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@eg = external global [4000 x i32], align 4
@ewg = extern_weak global [4000 x i32], align 4
@G = global bfloat +qnan
@G.1 = global i1 true
@G.2 = global float +qnan
@G.3 = global float 4.200000e+01

; Function Attrs: nounwind
define void @constraint_o_with_multi_operands() #0 {
  %A = alloca float, align 4
  %L4 = load i8, ptr %A, align 1
  %G = getelementptr half, ptr %A, i8 %L4
  store float poison, ptr %A, align 4
  %LGV2 = load float, ptr @G.3, align 4
  %LGV1 = load float, ptr %G, align 4
  %LGV = load bfloat, ptr @G, align 2
  call void asm "sw zero, $0 \\n sw zero, $1", "=*o,=*o"(ptr elementtype(i32) @eg, ptr elementtype(i32) @eg)
  %B = fadd float %LGV1, %LGV2
  %C = fcmp ord bfloat 9.183550e-41, %LGV
  store i1 %C, ptr @G.1, align 1
  store float %B, ptr %A, align 4
  ret void
}

; Function Attrs: nounwind
define void @constraint_A_with_multi_operands() #0 {
  call void asm "sw zero, $0 \\n sw zero, $1", "=*A,=*A"(ptr elementtype(i32) @eg, ptr elementtype(i32) @eg)
  %B = and <vscale x 8 x i8> splat (i8 16), zeroinitializer
  %B1 = xor <vscale x 8 x i8> %B, %B
  store <vscale x 8 x i8> %B1, ptr poison, align 8
  ret void
}

attributes #0 = { nounwind }
