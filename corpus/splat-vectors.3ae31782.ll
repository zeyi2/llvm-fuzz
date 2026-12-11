; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+d,+zvfh -O0 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i128 170141183460469231731687303715884105727
@G.2 = global i1 true

define <vscale x 4 x i32> @splat_c3_nxv4i32(<vscale x 4 x i32> %v) {
  %LGV = load i128, ptr @G.1, align 4
  %x = extractelement <vscale x 4 x i32> %v, i32 3
  %ins = insertelement <vscale x 4 x i32> poison, i32 %x, i32 0
  %splat = shufflevector <vscale x 4 x i32> %ins, <vscale x 4 x i32> poison, <vscale x 4 x i32> zeroinitializer
  %C = icmp ugt i128 %LGV, 0
  store i1 %C, ptr @G.2, align 1
  ret <vscale x 4 x i32> %splat
}

declare <vscale x 4 x i32> @splat_idx_nxv4i32(<vscale x 4 x i32>, i64)

declare <vscale x 8 x i16> @splat_c4_nxv8i16(<vscale x 8 x i16>)

declare <vscale x 8 x i16> @splat_idx_nxv8i16(<vscale x 8 x i16>, i64)

declare <vscale x 2 x half> @splat_c1_nxv2f16(<vscale x 2 x half>)

declare <vscale x 2 x half> @splat_idx_nxv2f16(<vscale x 2 x half>, i64)

declare <vscale x 4 x float> @splat_c3_nxv4f32(<vscale x 4 x float>)

declare <vscale x 4 x float> @splat_idx_nxv4f32(<vscale x 4 x float>, i64)

define <vscale x 8 x float> @splat_idx_nxv4f32_nxv8f32(<vscale x 4 x float> %v, i64 %idx) {
  %LGV = load i1, ptr @G, align 1
  %x = extractelement <vscale x 4 x float> %v, i64 %idx
  %ins = insertelement <vscale x 8 x float> poison, float %x, i32 0
  %C = icmp uge i1 %LGV, false
  %splat = shufflevector <vscale x 8 x float> %ins, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  store i1 %C, ptr poison, align 1
  ret <vscale x 8 x float> %splat
}

declare <vscale x 4 x float> @splat_idx_v4f32_nxv4f32(<4 x float>, i64)

declare <8 x float> @splat_idx_nxv4f32_v8f32(<vscale x 4 x float>, i64)

declare <vscale x 4 x float> @splat_idx_nxv8f32_nxv4f32_constant_0(<vscale x 8 x float>)

define <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_0(<vscale x 8 x i8> %v) {
  %A = alloca <vscale x 8 x i1>, align 1
  store <vscale x 8 x i1> poison, ptr %A, align 1
  %x = extractelement <vscale x 8 x i8> %v, i64 0
  %C = icmp sge <vscale x 8 x i8> %v, %v
  %ins = insertelement <vscale x 4 x i8> poison, i8 %x, i32 0
  %splat = shufflevector <vscale x 4 x i8> %ins, <vscale x 4 x i8> poison, <vscale x 4 x i32> zeroinitializer
  store <vscale x 8 x i1> %C, ptr %A, align 1
  ret <vscale x 4 x i8> %splat
}

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_3(<vscale x 8 x i8>)

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_15(<vscale x 8 x i8>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_0(<vscale x 4 x float>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_7(<vscale x 4 x float>)

declare <vscale x 2 x float> @splat_idx_illegal_type(<3 x float>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_8(<vscale x 4 x float>)
