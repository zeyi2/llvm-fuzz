; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zfhmin,+zfbfmin,+zvfhmin,+zvfbfmin,+zve32x -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 -128
@G.1 = global i8 127
@G.2 = global <4 x float> zeroinitializer
@G.3 = global <4 x i1> splat (i1 true)
@G.4 = global i8 -128

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

declare <vscale x 8 x half> @vsplat_nxv8f16(half)

define <vscale x 8 x half> @vsplat_zero_nxv8f16() {
  %LGV1 = load <4 x float>, ptr @G.2, align 16
  %C = fcmp olt <4 x float> splat (float 1.000000e+00), %LGV1
  store <4 x i1> %C, ptr @G.3, align 1
  ret <vscale x 8 x half> zeroinitializer
}

declare <vscale x 8 x float> @vsplat_nxv8f32(float)

define <vscale x 8 x float> @vsplat_zero_nxv8f32() {
  %LGV = load i8, ptr @G.4, align 1
  %B = mul i8 %LGV, 16
  store i8 %B, ptr @G.1, align 1
  ret <vscale x 8 x float> zeroinitializer
}

define <vscale x 8 x double> @vsplat_nxv8f64(double %f) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %head = insertelement <vscale x 8 x double> poison, double %f, i32 0
  %C = fcmp ult double %f, %f
  %splat = shufflevector <vscale x 8 x double> %head, <vscale x 8 x double> poison, <vscale x 8 x i32> zeroinitializer
  store i1 %C, ptr %A, align 1
  ret <vscale x 8 x double> %splat
}

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

define <vscale x 8 x float> @vsplat_load_nxv8f32(ptr %ptr) {
  %A = alloca i8, align 1
  store i8 poison, ptr %A, align 1
  %LGV1 = load i8, ptr @G.1, align 1
  %LGV = load i8, ptr @G, align 1
  %f = load float, ptr %ptr, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %B = sub i8 %LGV, %LGV1
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  store i8 %B, ptr %A, align 1
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
