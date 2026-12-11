; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+d,+zvfh -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global double 4.940660e-324
@G.1 = global double 0.000000e+00

declare <vscale x 4 x i32> @splat_c3_nxv4i32(<vscale x 4 x i32>)

declare <vscale x 4 x i32> @splat_idx_nxv4i32(<vscale x 4 x i32>, i64)

declare <vscale x 8 x i16> @splat_c4_nxv8i16(<vscale x 8 x i16>)

declare <vscale x 8 x i16> @splat_idx_nxv8i16(<vscale x 8 x i16>, i64)

declare <vscale x 2 x half> @splat_c1_nxv2f16(<vscale x 2 x half>)

declare <vscale x 2 x half> @splat_idx_nxv2f16(<vscale x 2 x half>, i64)

define <vscale x 4 x float> @splat_c3_nxv4f32(<vscale x 4 x float> %v) {
  %A = alloca <vscale x 4 x i1>, align 1
  store <vscale x 4 x i1> poison, ptr %A, align 1
  %x = extractelement <vscale x 4 x float> %v, i64 3
  %ins = insertelement <vscale x 4 x float> poison, float %x, i32 0
  %splat = shufflevector <vscale x 4 x float> %ins, <vscale x 4 x float> poison, <vscale x 4 x i32> zeroinitializer
  %C = fcmp one <vscale x 4 x float> %v, splat (float f0x7F7FFFFF)
  store <vscale x 4 x i1> %C, ptr %A, align 1
  ret <vscale x 4 x float> %splat
}

declare <vscale x 4 x float> @splat_idx_nxv4f32(<vscale x 4 x float>, i64)

define <vscale x 8 x float> @splat_idx_nxv4f32_nxv8f32(<vscale x 4 x float> %v, i64 %idx) {
  %LGV1 = load double, ptr @G.1, align 8
  %LGV = load double, ptr @G, align 8
  %x = extractelement <vscale x 4 x float> %v, i64 %idx
  %ins = insertelement <vscale x 8 x float> poison, float %x, i32 0
  %splat = shufflevector <vscale x 8 x float> %ins, <vscale x 8 x float> poison, <vscale x 8 x i32> zeroinitializer
  %C = fcmp ugt double %LGV, %LGV1
  store i1 %C, ptr poison, align 1
  ret <vscale x 8 x float> %splat
}

declare <vscale x 4 x float> @splat_idx_v4f32_nxv4f32(<4 x float>, i64)

declare <8 x float> @splat_idx_nxv4f32_v8f32(<vscale x 4 x float>, i64)

declare <vscale x 4 x float> @splat_idx_nxv8f32_nxv4f32_constant_0(<vscale x 8 x float>)

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_0(<vscale x 8 x i8>)

define <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_3(<vscale x 8 x i8> %v) {
  %A = alloca <vscale x 8 x i8>, align 8
  store <vscale x 8 x i8> poison, ptr %A, align 8
  %x = extractelement <vscale x 8 x i8> %v, i64 3
  %ins = insertelement <vscale x 4 x i8> poison, i8 %x, i32 0
  %splat = shufflevector <vscale x 4 x i8> %ins, <vscale x 4 x i8> poison, <vscale x 4 x i32> zeroinitializer
  %B = add <vscale x 8 x i8> %v, splat (i8 127)
  store <vscale x 8 x i8> %B, ptr %A, align 8
  ret <vscale x 4 x i8> %splat
}

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_15(<vscale x 8 x i8>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_0(<vscale x 4 x float>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_7(<vscale x 4 x float>)

declare <vscale x 2 x float> @splat_idx_illegal_type(<3 x float>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_8(<vscale x 4 x float>)
