; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+f,+d,+zfbfmin,+zvfbfmin,+v -O3 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 1
@G.1 = global i16 0
@G.2 = global ptr poison
@G.3 = global i64 -9223372036854775808
@G.4 = global <4 x float> zeroinitializer
@G.5 = global double 4.940660e-324
@G.6 = global double f0x7FEFFFFFFFFFFFFF

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %LGV = load <4 x float>, ptr @G.4, align 16
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %B = fmul <4 x float> splat (float +inf), %LGV
  %C = fcmp false <vscale x 8 x bfloat> %head, splat (bfloat 3.389530e+38)
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  store <vscale x 8 x i1> %C, ptr poison, align 1
  store <4 x float> %B, ptr poison, align 16
  ret <vscale x 8 x bfloat> %splat
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV2 = load double, ptr @G.5, align 8
  %LGV = load i64, ptr @G.3, align 4
  %B1 = xor i64 42, %LGV
  %A = alloca i8, align 1
  store i8 poison, ptr %A, align 1
  %B = ashr i8 0, 42
  store i8 %B, ptr %A, align 1
  store i64 %B1, ptr %A, align 4
  %B3 = fmul double +inf, %LGV2
  store double %B3, ptr @G.6, align 8
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %A = alloca i1, align 1
  %L = load i16, ptr %A, align 2
  %G = getelementptr ptr, ptr %A, i16 %L
  store i1 poison, ptr %A, align 1
  %LGV1 = load i16, ptr @G.1, align 2
  %LGV = load i16, ptr @G, align 2
  %C = icmp sgt i16 %LGV, %LGV1
  store i1 %C, ptr %A, align 1
  store ptr %G, ptr @G.2, align 8
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
