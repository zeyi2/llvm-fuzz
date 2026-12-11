; isel-diff-config: -mtriple=riscv32 -target-abi ilp32d -verify-machineinstrs -mattr=+f,+d,+experimental-zvfbfa,+v -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 256
@G.1 = global i16 -1
@G.2 = global ptr poison
@G.3 = global float 0.000000e+00
@G.4 = global i1 false

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %A = alloca <vscale x 8 x bfloat>, align 16
  %L = load i8, ptr %A, align 1
  %C = fcmp uno bfloat %f, %f
  store <vscale x 8 x bfloat> poison, ptr %A, align 16
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  %G = getelementptr <vscale x 8 x bfloat>, ptr %A, i8 %L
  store <vscale x 8 x bfloat> %splat, ptr %A, align 16
  store ptr %G, ptr @G.2, align 8
  store i1 %C, ptr %G, align 1
  ret <vscale x 8 x bfloat> %splat
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV1 = load float, ptr @G.3, align 4
  %C = fcmp ord float f0x7F7FFFFF, %LGV1
  store i1 %C, ptr @G.4, align 1
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %LGV = load i16, ptr @G, align 2
  %B = sdiv <vscale x 2 x i32> splat (i32 42), splat (i32 42)
  store <vscale x 2 x i32> %B, ptr poison, align 8
  %C = icmp sgt <vscale x 2 x i32> %B, zeroinitializer
  %B2 = ashr i16 %LGV, 0
  store <vscale x 2 x i1> %C, ptr poison, align 1
  store i16 %B2, ptr @G.1, align 2
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
