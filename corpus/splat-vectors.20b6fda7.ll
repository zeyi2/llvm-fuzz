; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+d,+zvfh,+zbkb -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true

declare <vscale x 4 x i32> @splat_c3_nxv4i32(<vscale x 4 x i32>)

declare <vscale x 4 x i32> @splat_idx_nxv4i32(<vscale x 4 x i32>, i64)

declare <vscale x 8 x i16> @splat_c4_nxv8i16(<vscale x 8 x i16>)

declare <vscale x 8 x i16> @splat_idx_nxv8i16(<vscale x 8 x i16>, i64)

define <vscale x 2 x half> @splat_c1_nxv2f16(<vscale x 2 x half> %v) {
  %x = extractelement <vscale x 2 x half> %v, i32 1
  %ins = insertelement <vscale x 2 x half> poison, half %x, i32 0
  %B = fadd <vscale x 2 x half> %v, splat (half 1.000000e+00)
  %splat = shufflevector <vscale x 2 x half> %ins, <vscale x 2 x half> poison, <vscale x 2 x i32> zeroinitializer
  store <vscale x 2 x half> %B, ptr poison, align 4
  ret <vscale x 2 x half> %splat
}

declare <vscale x 2 x half> @splat_idx_nxv2f16(<vscale x 2 x half>, i64)

declare <vscale x 4 x float> @splat_c3_nxv4f32(<vscale x 4 x float>)

declare <vscale x 4 x float> @splat_idx_nxv4f32(<vscale x 4 x float>, i64)

declare <vscale x 8 x float> @splat_idx_nxv4f32_nxv8f32(<vscale x 4 x float>, i64)

declare <vscale x 4 x float> @splat_idx_v4f32_nxv4f32(<4 x float>, i64)

declare <8 x float> @splat_idx_nxv4f32_v8f32(<vscale x 4 x float>, i64)

define <vscale x 4 x float> @splat_idx_nxv8f32_nxv4f32_constant_0(<vscale x 8 x float> %v) {
  %x = extractelement <vscale x 8 x float> %v, i64 0
  %C = fcmp ogt float %x, 0.000000e+00
  %ins = insertelement <vscale x 4 x float> poison, float %x, i32 0
  %splat = shufflevector <vscale x 4 x float> %ins, <vscale x 4 x float> poison, <vscale x 4 x i32> zeroinitializer
  store i1 %C, ptr @G, align 1
  ret <vscale x 4 x float> %splat
}

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_0(<vscale x 8 x i8>)

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_3(<vscale x 8 x i8>)

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_15(<vscale x 8 x i8>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_0(<vscale x 4 x float>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_7(<vscale x 4 x float>)

declare <vscale x 2 x float> @splat_idx_illegal_type(<3 x float>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_8(<vscale x 4 x float>)
