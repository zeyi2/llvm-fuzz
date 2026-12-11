; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+zvfh,+zvfbfmin,+c -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i1 true
@G.2 = global float 4.200000e+01

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

declare <vscale x 8 x half> @vsplat_nxv8f16(half)

declare <vscale x 8 x half> @vsplat_zero_nxv8f16()

define <vscale x 8 x float> @vsplat_nxv8f32(float %f) {
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %B = fsub <vscale x 8 x float> %splat, splat (float 1.401300e-45)
  ret <vscale x 8 x float> %B
}

declare <vscale x 8 x float> @vsplat_zero_nxv8f32()

declare <vscale x 8 x double> @vsplat_nxv8f64(double)

define <vscale x 8 x double> @vsplat_zero_nxv8f64() {
  %LGV = load float, ptr @G.2, align 4
  %C = fcmp uno float +qnan, %LGV
  store i1 %C, ptr @G.1, align 1
  ret <vscale x 8 x double> zeroinitializer
}

declare <vscale x 8 x float> @vsplat_load_nxv8f32(ptr)

define <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr %ptr) #0 {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load i1, ptr @G.1, align 1
  %LGV = load i1, ptr @G, align 1
  %B = sdiv i1 %LGV, %LGV1
  %f = load float, ptr %ptr, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  store i1 %B, ptr %A, align 1
  ret <vscale x 8 x float> %splat
}

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
