; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+zfhmin,+zfbfmin,+zvfhmin,+zvfbfmin -O0 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float 0.000000e+00
@G.1 = global i32 0
@G.2 = global i32 0
@G.3 = global float 1.401300e-45
@G.4 = global i16 32767
@G.5 = global i128 170141183460469231731687303715884105727

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

define <vscale x 8 x half> @vsplat_nxv8f16(half %f) {
  %A = alloca i16, align 2
  store i16 poison, ptr %A, align 2
  %LGV = load i16, ptr @G.4, align 2
  %head = insertelement <vscale x 8 x half> poison, half %f, i32 0
  %B = lshr i16 0, %LGV
  %splat = shufflevector <vscale x 8 x half> %head, <vscale x 8 x half> poison, <vscale x 8 x i32> zeroinitializer
  store i16 %B, ptr %A, align 2
  ret <vscale x 8 x half> %splat
}

define <vscale x 8 x half> @vsplat_zero_nxv8f16() {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load float, ptr @G, align 4
  %C = fcmp ugt float %LGV, +qnan
  store i1 %C, ptr %A, align 1
  ret <vscale x 8 x half> zeroinitializer
}

define <vscale x 8 x float> @vsplat_nxv8f32(float %f) {
  %LGV1 = load float, ptr @G.3, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %C = fcmp one float %f, %LGV1
  store i1 %C, ptr poison, align 1
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_zero_nxv8f32()

define <vscale x 8 x double> @vsplat_nxv8f64(double %f) {
  %LGV1 = load i32, ptr @G.2, align 4
  %LGV = load i32, ptr @G.1, align 4
  %head = insertelement <vscale x 8 x double> poison, double %f, i32 0
  %C = icmp uge i32 %LGV, %LGV1
  %B = or i128 170141183460469231731687303715884105727, -1
  %splat = shufflevector <vscale x 8 x double> %head, <vscale x 8 x double> poison, <vscale x 8 x i32> zeroinitializer
  store i1 %C, ptr poison, align 1
  store i128 %B, ptr @G.5, align 4
  ret <vscale x 8 x double> %splat
}

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

declare <vscale x 8 x float> @vsplat_load_nxv8f32(ptr)

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
