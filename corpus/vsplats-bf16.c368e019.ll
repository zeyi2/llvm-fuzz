; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+f,+d,+zfbfmin,+zvfbfmin,+v,+zicsr -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i16 256

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %B = fsub <vscale x 8 x bfloat> %head, %head
  ret <vscale x 8 x bfloat> %B
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV = load i16, ptr @G.1, align 2
  %C = icmp sle i16 0, %LGV
  store i1 %C, ptr @G, align 1
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %B = ashr i1 true, false
  store i1 %B, ptr @G, align 1
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
