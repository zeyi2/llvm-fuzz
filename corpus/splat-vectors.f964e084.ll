; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+d,+zvfh -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 0
@G.1 = global double 0.000000e+00
@G.2 = global <4 x float> splat (float +inf)

declare <vscale x 4 x i32> @splat_c3_nxv4i32(<vscale x 4 x i32>)

declare <vscale x 4 x i32> @splat_idx_nxv4i32(<vscale x 4 x i32>, i64)

define <vscale x 8 x i16> @splat_c4_nxv8i16(<vscale x 8 x i16> %v) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load double, ptr @G.1, align 8
  %C = fcmp oeq double %LGV, 4.940660e-324
  %x = extractelement <vscale x 8 x i16> %v, i32 4
  %ins = insertelement <vscale x 8 x i16> poison, i16 %x, i32 0
  %splat = shufflevector <vscale x 8 x i16> %ins, <vscale x 8 x i16> poison, <vscale x 8 x i32> zeroinitializer
  store i1 %C, ptr %A, align 1
  ret <vscale x 8 x i16> %splat
}

declare <vscale x 8 x i16> @splat_idx_nxv8i16(<vscale x 8 x i16>, i64)

declare <vscale x 2 x half> @splat_c1_nxv2f16(<vscale x 2 x half>)

declare <vscale x 2 x half> @splat_idx_nxv2f16(<vscale x 2 x half>, i64)

declare <vscale x 4 x float> @splat_c3_nxv4f32(<vscale x 4 x float>)

define <vscale x 4 x float> @splat_idx_nxv4f32(<vscale x 4 x float> %v, i64 %idx) {
  %LGV = load i64, ptr @G, align 4
  %B = or i64 %idx, %LGV
  %x = extractelement <vscale x 4 x float> %v, i64 %idx
  %ins = insertelement <vscale x 4 x float> poison, float %x, i32 0
  %splat = shufflevector <vscale x 4 x float> %ins, <vscale x 4 x float> poison, <vscale x 4 x i32> zeroinitializer
  store i64 %B, ptr poison, align 4
  ret <vscale x 4 x float> %splat
}

declare <vscale x 8 x float> @splat_idx_nxv4f32_nxv8f32(<vscale x 4 x float>, i64)

declare <vscale x 4 x float> @splat_idx_v4f32_nxv4f32(<4 x float>, i64)

declare <8 x float> @splat_idx_nxv4f32_v8f32(<vscale x 4 x float>, i64)

declare <vscale x 4 x float> @splat_idx_nxv8f32_nxv4f32_constant_0(<vscale x 8 x float>)

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_0(<vscale x 8 x i8>)

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_3(<vscale x 8 x i8>)

define <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_15(<vscale x 8 x i8> %v) {
  %A = alloca <vscale x 8 x i8>, align 8
  store <vscale x 8 x i8> poison, ptr %A, align 8
  %x = extractelement <vscale x 8 x i8> %v, i64 15
  %ins = insertelement <vscale x 4 x i8> poison, i8 %x, i32 0
  %splat = shufflevector <vscale x 4 x i8> %ins, <vscale x 4 x i8> poison, <vscale x 4 x i32> zeroinitializer
  %B = mul <vscale x 8 x i8> %v, %v
  store <vscale x 8 x i8> %B, ptr %A, align 8
  ret <vscale x 4 x i8> %splat
}

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_0(<vscale x 4 x float>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_7(<vscale x 4 x float>)

define <vscale x 2 x float> @splat_idx_illegal_type(<3 x float> %v) {
entry:
  %A = alloca <4 x i1>, align 1
  store <4 x i1> poison, ptr %A, align 1
  %LGV = load <4 x float>, ptr @G.2, align 16
  %x = extractelement <3 x float> %v, i64 0
  %C = fcmp une <4 x float> %LGV, splat (float 1.000000e+00)
  %ins = insertelement <vscale x 2 x float> poison, float %x, i64 0
  %splat = shufflevector <vscale x 2 x float> %ins, <vscale x 2 x float> poison, <vscale x 2 x i32> zeroinitializer
  store <4 x i1> %C, ptr %A, align 1
  ret <vscale x 2 x float> %splat
}

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_8(<vscale x 4 x float>)
