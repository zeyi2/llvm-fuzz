; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+f,+d,+zfbfmin,+zvfbfmin,+v -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 0
@G.1 = global i128 -1
@G.2 = global i1 false
@G.3 = global bfloat +inf
@G.4 = global i1 false

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %LGV = load bfloat, ptr @G.3, align 2
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %C = fcmp ueq bfloat %f, %LGV
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  %B = fdiv <vscale x 8 x bfloat> %splat, %head
  store i1 %C, ptr @G.4, align 1
  ret <vscale x 8 x bfloat> %B
}

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %LGV = load i128, ptr @G, align 4
  %C = icmp sge i128 %LGV, -170141183460469231731687303715884105728
  %B = lshr i128 %LGV, 0
  store i128 %B, ptr @G.1, align 4
  store i1 %C, ptr @G.2, align 1
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
