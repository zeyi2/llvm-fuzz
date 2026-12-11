; isel-diff-config: -mtriple=riscv32 -target-abi ilp32d -verify-machineinstrs -mattr=+f,+experimental-zvfbfa,+v,+zba -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i8> splat (i8 1)
@G.1 = global half 5.960460e-08
@G.2 = global i1 true
@G.3 = global i64 -9223372036854775808
@G.4 = global i64 1

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %B = xor i32 42, 42
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  %B1 = fdiv <vscale x 8 x bfloat> %splat, splat (bfloat 1.000000e+00)
  store i32 %B, ptr poison, align 4
  store <vscale x 8 x bfloat> %B1, ptr poison, align 16
  ret <vscale x 8 x bfloat> %splat
}

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %LGV2 = load i64, ptr @G.3, align 4
  %LGV = load half, ptr @G.1, align 2
  %B = or <8 x i8> splat (i8 -1), splat (i8 -128)
  %B1 = xor <8 x i8> %B, %B
  store <8 x i8> %B, ptr @G, align 8
  %C = fcmp oge half 0.000000e+00, %LGV
  %B3 = srem i64 1, %LGV2
  store <8 x i8> %B1, ptr poison, align 8
  store i1 %C, ptr @G.2, align 1
  store i64 %B3, ptr @G.4, align 4
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
