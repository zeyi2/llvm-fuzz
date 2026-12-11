; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+zvfh -O1 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i1 false
@G.2 = global <4 x i32> splat (i32 2147483647)
@G.3 = global <4 x i1> splat (i1 true)

declare <vscale x 4 x i32> @splat_c3_nxv4i32(<vscale x 4 x i32>)

declare <vscale x 4 x i32> @splat_idx_nxv4i32(<vscale x 4 x i32>, i64)

declare <vscale x 8 x i16> @splat_c4_nxv8i16(<vscale x 8 x i16>)

define <vscale x 8 x i16> @splat_idx_nxv8i16(<vscale x 8 x i16> %v, i64 %idx) {
  %LGV = load i1, ptr @G.1, align 1
  %x = extractelement <vscale x 8 x i16> %v, i64 %idx
  %ins = insertelement <vscale x 8 x i16> poison, i16 %x, i32 0
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  %splat = shufflevector <vscale x 8 x i16> %ins, <vscale x 8 x i16> poison, <vscale x 8 x i32> zeroinitializer
  ret <vscale x 8 x i16> %splat

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %F, %0
  br i1 %LGV, label %F, label %BB
}

define <vscale x 2 x half> @splat_c1_nxv2f16(<vscale x 2 x half> %v) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %x = extractelement <vscale x 2 x half> %v, i32 1
  %C = fcmp uge half %x, %x
  %ins = insertelement <vscale x 2 x half> poison, half %x, i32 0
  %splat = shufflevector <vscale x 2 x half> %ins, <vscale x 2 x half> poison, <vscale x 2 x i32> zeroinitializer
  store i1 %C, ptr %A, align 1
  ret <vscale x 2 x half> %splat
}

declare <vscale x 2 x half> @splat_idx_nxv2f16(<vscale x 2 x half>, i64)

declare <vscale x 4 x float> @splat_c3_nxv4f32(<vscale x 4 x float>)

declare <vscale x 4 x float> @splat_idx_nxv4f32(<vscale x 4 x float>, i64)

declare <vscale x 8 x float> @splat_idx_nxv4f32_nxv8f32(<vscale x 4 x float>, i64)

declare <vscale x 4 x float> @splat_idx_v4f32_nxv4f32(<4 x float>, i64)

declare <8 x float> @splat_idx_nxv4f32_v8f32(<vscale x 4 x float>, i64)

declare <vscale x 4 x float> @splat_idx_nxv8f32_nxv4f32_constant_0(<vscale x 8 x float>)

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_0(<vscale x 8 x i8>)

declare <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_3(<vscale x 8 x i8>)

define <vscale x 4 x i8> @splat_idx_nxv8i8_nxv4i8_constant_15(<vscale x 8 x i8> %v) {
  %LGV = load <4 x i32>, ptr @G.2, align 16
  %x = extractelement <vscale x 8 x i8> %v, i64 15
  %C = icmp ult <4 x i32> %LGV, splat (i32 42)
  %ins = insertelement <vscale x 4 x i8> poison, i8 %x, i32 0
  %splat = shufflevector <vscale x 4 x i8> %ins, <vscale x 4 x i8> poison, <vscale x 4 x i32> zeroinitializer
  store <4 x i1> %C, ptr @G.3, align 1
  ret <vscale x 4 x i8> %splat
}

define <8 x float> @splat_idx_nxv4f32_v8f32_constant_0(<vscale x 4 x float> %v) {
  %x = extractelement <vscale x 4 x float> %v, i64 0
  %ins = insertelement <8 x float> poison, float %x, i32 0
  %splat = shufflevector <8 x float> %ins, <8 x float> poison, <8 x i32> zeroinitializer
  %C = icmp ugt i32 0, 0
  store i1 %C, ptr @G, align 1
  ret <8 x float> %splat
}

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_7(<vscale x 4 x float>)

declare <vscale x 2 x float> @splat_idx_illegal_type(<3 x float>)

declare <8 x float> @splat_idx_nxv4f32_v8f32_constant_8(<vscale x 4 x float>)
