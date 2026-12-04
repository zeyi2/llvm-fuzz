; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvfh,+zvfbfmin,+zfh -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float +inf
@G.1 = global i1 false
@G.2 = global <2 x i64> splat (i64 -9223372036854775808)
@G.3 = global <4 x i32> splat (i32 -1)

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

define <vscale x 8 x half> @vsplat_nxv8f16(half %f) {
  %head = insertelement <vscale x 8 x half> poison, half %f, i32 0
  %C = fcmp olt <vscale x 8 x half> %head, %head
  %splat = shufflevector <vscale x 8 x half> %head, <vscale x 8 x half> poison, <vscale x 8 x i32> zeroinitializer
  store <vscale x 8 x i1> %C, ptr poison, align 1
  ret <vscale x 8 x half> %splat
}

declare <vscale x 8 x half> @vsplat_zero_nxv8f16()

define <vscale x 8 x float> @vsplat_nxv8f32(float %f) {
  %LGV = load float, ptr @G, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %C = fcmp true float %LGV, 1.401300e-45
  store i1 %C, ptr @G.1, align 1
  ret <vscale x 8 x float> %splat
}

define <vscale x 8 x float> @vsplat_zero_nxv8f32() {
  %B = or <2 x i64> splat (i64 42), splat (i64 -1)
  store <2 x i64> %B, ptr @G.2, align 16
  %B1 = lshr i8 -128, 0
  store i8 %B1, ptr poison, align 1
  ret <vscale x 8 x float> zeroinitializer
}

define <vscale x 8 x double> @vsplat_nxv8f64(double %f) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %head = insertelement <vscale x 8 x double> poison, double %f, i32 0
  %splat = shufflevector <vscale x 8 x double> %head, <vscale x 8 x double> poison, <vscale x 8 x i32> zeroinitializer
  %C = fcmp ueq double %f, %f
  store i1 %C, ptr %A, align 1
  ret <vscale x 8 x double> %splat
}

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

define <vscale x 8 x float> @vsplat_load_nxv8f32(ptr %ptr) {
  %f = load float, ptr %ptr, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %B = srem <4 x i32> splat (i32 2147483647), zeroinitializer
  store <4 x i32> %B, ptr @G.3, align 16
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
