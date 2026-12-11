; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zfhmin,+zfbfmin,+zvfhmin,+zvfbfmin,+zve32x,+a -O3 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i1 true
@G.2 = global <4 x float> splat (float +inf)
@G.3 = global <4 x i1> splat (i1 true)
@G.4 = global half +inf

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load i1, ptr @G.1, align 1
  %LGV = load i1, ptr @G, align 1
  %B = add i1 %LGV, %LGV1
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %C = fcmp oge <vscale x 8 x bfloat> %head, splat (bfloat 1.000000e+00)
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  %C3 = fcmp ole bfloat %f, %f
  store i1 %B, ptr poison, align 1
  store <vscale x 8 x i1> %C, ptr poison, align 1
  store i1 %C3, ptr %A, align 1
  ret <vscale x 8 x bfloat> %splat
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %B = and i32 0, 65536
  store i32 %B, ptr %A, align 4
  ret <vscale x 8 x bfloat> zeroinitializer
}

declare <vscale x 8 x half> @vsplat_nxv8f16(half)

define <vscale x 8 x half> @vsplat_zero_nxv8f16() {
  %LGV = load <4 x float>, ptr @G.2, align 16
  %C = fcmp ule <4 x float> splat (float +inf), %LGV
  store <4 x i1> %C, ptr @G.3, align 1
  ret <vscale x 8 x half> zeroinitializer
}

declare <vscale x 8 x float> @vsplat_nxv8f32(float)

declare <vscale x 8 x float> @vsplat_zero_nxv8f32()

declare <vscale x 8 x double> @vsplat_nxv8f64(double)

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

define <vscale x 8 x float> @vsplat_load_nxv8f32(ptr %ptr) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load half, ptr @G.4, align 2
  %B = fadd half +inf, +qnan
  %C = fcmp one half %B, %LGV
  %f = load float, ptr %ptr, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  store half %B, ptr poison, align 2
  store i1 %C, ptr %A, align 1
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
