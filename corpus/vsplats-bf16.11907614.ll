; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+f,+d,+zfbfmin,+zvfbfmin,+v,+zcb,+zfh -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %C = fcmp true float 1.401300e-45, 1.000000e+00
  %C1 = fcmp oge <vscale x 8 x bfloat> %head, %head
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  store i1 %C, ptr poison, align 1
  store <vscale x 8 x i1> %C1, ptr poison, align 1
  ret <vscale x 8 x bfloat> %splat
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %C = icmp eq i64 0, 0
  store i1 %C, ptr @G, align 1
  ret <vscale x 8 x bfloat> zeroinitializer
}

declare <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16()
