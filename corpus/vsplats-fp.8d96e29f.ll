; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvfhmin,+zvfbfmin -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 2147483647)
@G.1 = global i128 170141183460469231731687303715884105727

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

declare <vscale x 8 x half> @vsplat_nxv8f16(half)

define <vscale x 8 x half> @vsplat_zero_nxv8f16() {
  %LGV = load <4 x i32>, ptr @G, align 16
  %B = mul <4 x i32> splat (i32 1), %LGV
  store <4 x i32> %B, ptr poison, align 16
  ret <vscale x 8 x half> zeroinitializer
}

declare <vscale x 8 x float> @vsplat_nxv8f32(float)

define <vscale x 8 x float> @vsplat_zero_nxv8f32() {
  %B = urem i128 170141183460469231731687303715884105727, 170141183460469231731687303715884105727
  store i128 %B, ptr @G.1, align 4
  ret <vscale x 8 x float> zeroinitializer
}

declare <vscale x 8 x double> @vsplat_nxv8f64(double)

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

declare <vscale x 8 x float> @vsplat_load_nxv8f32(ptr)

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
