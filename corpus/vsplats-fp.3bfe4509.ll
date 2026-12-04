; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvfh,+zvfbfmin -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i1 false
@G.2 = global <8 x i8> splat (i8 42)
@G.4 = global i1 false

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %A = alloca <8 x i8>, align 8
  store <8 x i8> poison, ptr %A, align 8
  %LGV = load <8 x i8>, ptr @G.2, align 8
  %S = shufflevector <8 x i8> zeroinitializer, <8 x i8> %LGV, <8 x i32> poison
  store <8 x i8> %S, ptr %A, align 8
  ret <vscale x 8 x bfloat> zeroinitializer
}

declare <vscale x 8 x half> @vsplat_nxv8f16(half)

define <vscale x 8 x half> @vsplat_zero_nxv8f16() {
  %A = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A, align 16
  %B = sdiv <2 x i64> splat (i64 9223372036854775807), splat (i64 9223372036854775807)
  store <2 x i64> %B, ptr %A, align 16
  ret <vscale x 8 x half> zeroinitializer
}

define <vscale x 8 x float> @vsplat_nxv8f32(float %f) {
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %E = extractelement <vscale x 8 x float> %splat, i1 true
  store float %E, ptr poison, align 4
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_zero_nxv8f32()

declare <vscale x 8 x double> @vsplat_nxv8f64(double)

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

declare <vscale x 8 x float> @vsplat_load_nxv8f32(ptr)

define <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr %ptr) #0 {
  %LGV = load i1, ptr @G, align 1
  %f = load float, ptr %ptr, align 4
  %B = urem i1 false, %LGV
  %C = icmp sle i1 %B, false
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %B2 = xor i16 -1, 32767
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %B1 = fmul float %f, 1.000000e+00
  store i1 %B, ptr @G.1, align 1
  store float %B1, ptr poison, align 4
  store i1 %C, ptr @G.4, align 1
  store i16 %B2, ptr poison, align 2
  ret <vscale x 8 x float> %splat
}

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
