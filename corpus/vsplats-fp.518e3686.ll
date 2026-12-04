; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvfh,+zvfbfmin,+zicond,+zcb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> zeroinitializer
@G.1 = global i1 true
@G.2 = global <4 x i1> zeroinitializer

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

declare <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16()

define <vscale x 8 x half> @vsplat_nxv8f16(half %f) {
  %head = insertelement <vscale x 8 x half> poison, half %f, i32 0
  %splat = shufflevector <vscale x 8 x half> %head, <vscale x 8 x half> poison, <vscale x 8 x i32> zeroinitializer
  %B = fsub <vscale x 8 x half> %head, %head
  store <vscale x 8 x half> %B, ptr poison, align 16
  ret <vscale x 8 x half> %splat
}

define <vscale x 8 x half> @vsplat_zero_nxv8f16() {
  %LGV = load i1, ptr @G.1, align 1
  %B = sub i1 false, %LGV
  store i1 %B, ptr poison, align 1
  ret <vscale x 8 x half> zeroinitializer
}

define <vscale x 8 x float> @vsplat_nxv8f32(float %f) {
  %A = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A, align 1
  %LGV = load <4 x float>, ptr @G, align 16
  %C = fcmp oeq <4 x float> %LGV, splat (float f0x7F7FFFFF)
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  store <4 x i1> %C, ptr %A, align 1
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_zero_nxv8f32()

declare <vscale x 8 x double> @vsplat_nxv8f64(double)

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

declare <vscale x 8 x float> @vsplat_load_nxv8f32(ptr)

define <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr %ptr) #0 {
  %C = icmp ule <4 x i32> splat (i32 42), splat (i32 65536)
  %f = load float, ptr %ptr, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  store <4 x i1> %C, ptr @G.2, align 1
  ret <vscale x 8 x float> %splat
}

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
