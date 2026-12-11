; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvfhmin,+zvfbfmin,+zba -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %A = alloca <vscale x 2 x float>, align 8
  store <vscale x 2 x float> poison, ptr %A, align 8
  %B = fadd <vscale x 2 x float> splat (float 1.401300e-45), splat (float 4.200000e+01)
  store <vscale x 2 x float> %B, ptr %A, align 8
  ret <vscale x 8 x bfloat> zeroinitializer
}

declare <vscale x 8 x half> @vsplat_nxv8f16(half)

declare <vscale x 8 x half> @vsplat_zero_nxv8f16()

define <vscale x 8 x float> @vsplat_nxv8f32(float %f) {
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %L = load i1, ptr %A, align 1
  switch i1 %L, label %SW_D [
    i1 true, label %SW_C
  ]

BB:                                               ; preds = %SW_C, %SW_D
  ret <vscale x 8 x float> %splat

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %SW_C, %0
  %LGV = load i1, ptr @G, align 1
  br i1 %LGV, label %SW_C, label %BB
}

declare <vscale x 8 x float> @vsplat_zero_nxv8f32()

define <vscale x 8 x double> @vsplat_nxv8f64(double %f) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = fcmp false double %f, 4.200000e+01
  %head = insertelement <vscale x 8 x double> poison, double %f, i32 0
  %splat = shufflevector <vscale x 8 x double> %head, <vscale x 8 x double> poison, <vscale x 8 x i32> zeroinitializer
  store i1 %C, ptr %A, align 1
  ret <vscale x 8 x double> %splat
}

declare <vscale x 8 x double> @vsplat_zero_nxv8f64()

define <vscale x 8 x float> @vsplat_load_nxv8f32(ptr %ptr) {
  %f = load float, ptr %ptr, align 4
  %head = insertelement <vscale x 8 x float> poison, float %f, i32 0
  %G = getelementptr <vscale x 8 x i8>, ptr %ptr, i32 2147483647
  %splat = shufflevector <vscale x 8 x float> %head, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  store ptr %G, ptr poison, align 8
  ret <vscale x 8 x float> %splat
}

declare <vscale x 8 x float> @vsplat_load_nxv8f32_optimized(ptr) #0

attributes #0 = { "target-features"="+optimized-zero-stride-load" }
