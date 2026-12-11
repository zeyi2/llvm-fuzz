; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+f,+d,+zfbfmin,+zvfbfmin,+v,+zbb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i16 32767
@G.2 = global i1 false
@G.3 = global i1 true

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %A = alloca i16, align 2
  store i16 poison, ptr %A, align 2
  %LGV = load i16, ptr @G.1, align 2
  %B = srem i16 %LGV, 42
  store i16 %B, ptr %A, align 2
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV3 = load i1, ptr @G.3, align 1
  %LGV2 = load i1, ptr @G.2, align 1
  %B4 = sub i1 %LGV2, %LGV3
  %LGV = load i1, ptr @G, align 1
  %B = mul i1 %LGV, true
  store i1 %B, ptr @G, align 1
  store i1 %B4, ptr %A, align 1
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
