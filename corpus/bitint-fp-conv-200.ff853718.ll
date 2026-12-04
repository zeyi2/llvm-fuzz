; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zdinx -O2 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <2 x i64> splat (i64 -9223372036854775808)
@G.1 = global i16 42
@G.2 = global i200 803469022129495137770981046170581301261101496891396417650687

; Function Attrs: nounwind
define void @test_bitint_200_add(ptr %a, ptr %b, ptr %out) #0 {
  %LGV = load i200, ptr @G.2, align 4
  %1 = load i200, ptr %a, align 8
  %2 = load i200, ptr %b, align 8
  %3 = add i200 %1, %2
  %C = icmp ult i200 %1, %LGV
  store i200 %3, ptr %out, align 8
  store i1 %C, ptr poison, align 1
  ret void
}

; Function Attrs: nounwind
define void @test_bitint_200_to_float(ptr %in, ptr %out) #0 {
  %A = alloca ptr, align 8
  store ptr poison, ptr %A, align 8
  %LGV1 = load i16, ptr @G.1, align 2
  %1 = load i200, ptr %in, align 8
  %G = getelementptr <2 x i64>, ptr %out, i16 %LGV1
  %2 = sitofp i200 %1 to float
  store float %2, ptr %out, align 4
  store ptr %G, ptr %A, align 8
  ret void
}

; Function Attrs: nounwind
define void @test_float_to_bitint_200(ptr %in, ptr %out) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %G = getelementptr i8, ptr %A, i128 -1
  %1 = load float, ptr %in, align 4
  %C = fcmp une float %1, 4.200000e+01
  %2 = fptosi float %1 to i200
  store i200 %2, ptr %out, align 8
  store i1 %C, ptr %A, align 1
  store ptr %G, ptr poison, align 8
  ret void
}

attributes #0 = { nounwind }
