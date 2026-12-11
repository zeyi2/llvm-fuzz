; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zfhmin,+zfbfmin,+zvfhmin,+zvfbfmin,+a,+zvbb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global bfloat 1.000000e+00
@G.1 = global i1 true
@G.2 = global <2 x i64> splat (i64 -1)
@G.4 = global <2 x i64> splat (i64 4294967296)

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %B1 = or i64 4294967296, 42
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  %B = fmul <vscale x 8 x bfloat> %head, %splat
  store i64 %B1, ptr poison, align 4
  ret <vscale x 8 x bfloat> %B
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV = load <2 x i64>, ptr @G.4, align 16
  %LGV1 = load <2 x i64>, ptr @G.2, align 16
  %S = shufflevector <2 x i64> splat (i64 9223372036854775807), <2 x i64> %LGV1, <2 x i32> poison
  store <2 x i64> %S, ptr poison, align 16
  %B = or <2 x i64> %LGV1, %LGV
  store <2 x i64> %B, ptr poison, align 16
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x half> @vsplat_nxv8f16(half %f) {
  %LGV = load bfloat, ptr @G, align 2
  %head = insertelement <vscale x 8 x half> poison, half %f, i32 0
  %splat = shufflevector <vscale x 8 x half> %head, <vscale x 8 x half> poison, <vscale x 8 x i32> zeroinitializer
  %C = fcmp une bfloat 9.183550e-41, %LGV
  store i1 %C, ptr @G.1, align 1
  ret <vscale x 8 x half> %splat
}

declare <vscale x 8 x half> @vsplat_zero_nxv8f16()

declare <vscale x 8 x float> @vsplat_nxv8f32(float)

define <vscale x 8 x float> @vsplat_zero_nxv8f32() {
  %C = fcmp ord double f0x7FEFFFFFFFFFFFFF, +inf
  store i1 %C, ptr poison, align 1
  ret <vscale x 8 x float> zeroinitializer
}

declare <vscale x 8 x double> @vsplat_nxv8f64(double)

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

declare <vscale x 8 x float> @vsplat_load_nxv8f32(ptr)

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
