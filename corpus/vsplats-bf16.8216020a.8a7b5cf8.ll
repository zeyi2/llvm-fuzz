; isel-diff-config: -mtriple=riscv32 -target-abi ilp32d -verify-machineinstrs -mattr=+f,+zfbfmin,+zvfbfmin,+v,+a -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i8> splat (i8 16)
@G.1 = global <8 x i1> zeroinitializer
@G.2 = global i64 4294967296
@G.3 = global i64 9223372036854775807
@G.4 = global double +inf
@G.5 = global i1 true
@G.6 = global i1 false

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV6 = load double, ptr @G.4, align 8
  %A = alloca <8 x i1>, align 1
  %G = getelementptr i8, ptr %A, i64 4294967296
  %C7 = fcmp ord double 4.940660e-324, %LGV6
  %L = load i1, ptr %G, align 1
  %C8 = fcmp ogt double %LGV6, %LGV6
  store <8 x i1> poison, ptr %A, align 1
  %LGV = load <8 x i8>, ptr @G, align 8
  %C = icmp sle <8 x i8> %LGV, splat (i8 -128)
  %C1 = icmp slt <8 x i1> %C, zeroinitializer
  %G4 = getelementptr ptr, ptr %G, i1 %L
  store <8 x i1> %C, ptr @G.1, align 1
  store <8 x i1> %C1, ptr %G4, align 1
  store ptr %G, ptr poison, align 8
  store i1 %C7, ptr @G.5, align 1
  store i1 %C8, ptr @G.6, align 1
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV1 = load i64, ptr @G.3, align 4
  %L = load i1, ptr %A, align 1
  switch i1 %L, label %SW_D [
    i1 false, label %SW_C
    i1 true, label %SW_C1
  ]

BB:                                               ; preds = %SW_C1, %SW_D
  %LGV = load i64, ptr @G.2, align 4
  %B = lshr i64 %LGV, -9223372036854775808
  %C = icmp ugt i64 %B, %LGV1
  store i1 %C, ptr poison, align 1
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  ret <vscale x 8 x bfloat> splat (bfloat 4.200000e+01)

SW_C1:                                            ; preds = %0
  br label %BB
}
