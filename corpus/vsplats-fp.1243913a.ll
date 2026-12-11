; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvfhmin,+zvfbfmin,+zcb,+zicsr -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i128 -170141183460469231731687303715884105728

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

define <vscale x 8 x half> @vsplat_nxv8f16(half %f) {
  %A = alloca <vscale x 8 x i1>, align 1
  store <vscale x 8 x i1> poison, ptr %A, align 1
  %head = insertelement <vscale x 8 x half> poison, half %f, i32 0
  %C = fcmp ogt <vscale x 8 x half> %head, splat (half 5.960460e-08)
  %splat = shufflevector <vscale x 8 x half> %head, <vscale x 8 x half> poison, <vscale x 8 x i32> zeroinitializer
  store <vscale x 8 x i1> %C, ptr %A, align 1
  ret <vscale x 8 x half> %splat
}

declare <vscale x 8 x half> @vsplat_zero_nxv8f16()

define <vscale x 8 x float> @vsplat_nxv8f32(float %f) {
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %C = fcmp oge float %f, 4.200000e+01
  store i1 %C, ptr @G, align 1
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_zero_nxv8f32()

define <vscale x 8 x double> @vsplat_nxv8f64(double %f) {
  %A = alloca i128, align 8
  store i128 poison, ptr %A, align 4
  %LGV = load i128, ptr @G.1, align 4
  %head = insertelement <vscale x 8 x double> poison, double %f, i32 0
  %splat = shufflevector <vscale x 8 x double> %head, <vscale x 8 x double> poison, <vscale x 8 x i32> zeroinitializer
  %B = and i128 %LGV, -1
  store i128 %B, ptr %A, align 4
  ret <vscale x 8 x double> %splat
}

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

declare <vscale x 8 x float> @vsplat_load_nxv8f32(ptr)

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
