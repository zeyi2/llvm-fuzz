; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvfhmin,+zvfbfmin,+zicsr -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 0

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

define <vscale x 8 x half> @vsplat_nxv8f16(half %f) {
  %head = insertelement <vscale x 8 x half> poison, half %f, i32 0
  %B = fmul <vscale x 8 x half> %head, splat (half +inf)
  %splat = shufflevector <vscale x 8 x half> %head, <vscale x 8 x half> poison, <vscale x 8 x i32> zeroinitializer
  store <vscale x 8 x half> %B, ptr poison, align 16
  ret <vscale x 8 x half> %splat
}

declare <vscale x 8 x half> @vsplat_zero_nxv8f16()

declare <vscale x 8 x float> @vsplat_nxv8f32(float)

declare <vscale x 8 x float> @vsplat_zero_nxv8f32()

declare <vscale x 8 x double> @vsplat_nxv8f64(double)

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

define <vscale x 8 x float> @vsplat_load_nxv8f32(ptr %ptr) {
  %LGV = load i8, ptr @G, align 1
  %B = or i8 %LGV, 127
  %f = load float, ptr %ptr, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  store i8 %B, ptr @G, align 1
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
