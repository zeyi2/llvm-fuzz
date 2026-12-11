; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+f,+d,+zfbfmin,+zvfbfmin,+v,+xtheadba -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global double +inf
@G.1 = global i128 0

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %A4 = alloca <8 x i1>, align 1
  store <8 x i1> poison, ptr %A4, align 1
  %A = alloca i1, align 1
  %L2 = load <8 x i8>, ptr %A, align 8
  %L = load <8 x i8>, ptr %A, align 8
  store i1 poison, ptr %A, align 1
  %C3 = icmp sgt <8 x i8> %L, %L2
  %LGV = load i128, ptr @G.1, align 4
  %C = icmp sgt i128 0, %LGV
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  store i1 %C, ptr %A, align 1
  store <8 x i1> %C3, ptr %A4, align 1
  ret <vscale x 8 x bfloat> %splat
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV = load double, ptr @G, align 8
  %C = fcmp ole double %LGV, f0x7FEFFFFFFFFFFFFF
  store i1 %C, ptr poison, align 1
  ret <vscale x 8 x bfloat> zeroinitializer
}

declare <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16()
