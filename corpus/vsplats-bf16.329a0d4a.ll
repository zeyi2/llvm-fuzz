; isel-diff-config: -mtriple=riscv32 -target-abi ilp32d -verify-machineinstrs -mattr=+f,+d,+experimental-zvfbfa,+v -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 1
@G.1 = global bfloat 1.000000e+00
@G.2 = global i1 true
@G.3 = global double 0.000000e+00

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %C = fcmp false <vscale x 8 x bfloat> %head, %head
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  store <vscale x 8 x i1> %C, ptr poison, align 1
  ret <vscale x 8 x bfloat> %splat
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV1 = load i1, ptr @G.2, align 1
  %LGV = load bfloat, ptr @G.1, align 2
  %C = fcmp ule bfloat %LGV, %LGV
  store i1 %C, ptr poison, align 1
  %B = xor i1 %C, %LGV1
  store i1 %B, ptr @G.2, align 1
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load double, ptr @G.3, align 8
  %C = fcmp une double 0.000000e+00, %LGV1
  %B2 = fadd double %LGV1, %LGV1
  %LGV = load i64, ptr @G, align 4
  %B = and i64 %LGV, 0
  store i64 %B, ptr poison, align 4
  store i1 %C, ptr %A, align 1
  store double %B2, ptr @G.3, align 8
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
