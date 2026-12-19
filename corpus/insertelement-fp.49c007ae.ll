; isel-diff-config: -mtriple=riscv64 -target-abi=lp64d -verify-machineinstrs -mattr=+zve64x,+zvl128b,+d,+zfhmin,+zfa -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float +inf
@G.1 = global float 1.000000e+00
@G.2 = global i32 2147483647
@G.3 = global i1 true

define void @insertelt_nxv4f16_0(ptr %p, half %elt) {
  %A = alloca ptr, align 8
  store ptr poison, ptr %A, align 8
  %v = load <vscale x 4 x half>, ptr %p, align 8
  %B = srem <2 x i64> splat (i64 -1), splat (i64 9223372036854775807)
  %r = insertelement <vscale x 4 x half> %v, half %elt, i32 0
  store <vscale x 4 x half> %r, ptr %p, align 8
  %G = getelementptr half, ptr %p, i32 42
  store <2 x i64> %B, ptr poison, align 16
  store ptr %G, ptr %A, align 8
  ret void
}

declare void @insertelt_nxv4f16_imm(ptr, half)

declare void @insertelt_nxv4f16_idx(ptr, half, i32)

define void @insertelt_nxv2f32_0(ptr %p, float %elt) {
  %LGV1 = load i32, ptr @G.2, align 4
  %v = load <vscale x 2 x float>, ptr %p, align 8
  %C = icmp slt i32 42, %LGV1
  %r = insertelement <vscale x 2 x float> %v, float %elt, i32 0
  store <vscale x 2 x float> %r, ptr %p, align 8
  store i1 %C, ptr @G.3, align 1
  ret void
}

declare void @insertelt_nxv2f32_imm(ptr, float)

define void @insertelt_nxv2f32_idx(ptr %p, float %elt, i32 %idx) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load float, ptr @G.1, align 4
  %LGV = load float, ptr @G, align 4
  %v = load <vscale x 2 x float>, ptr %p, align 8
  %C = fcmp false float %LGV, %LGV1
  %r = insertelement <vscale x 2 x float> %v, float %elt, i32 %idx
  store <vscale x 2 x float> %r, ptr %p, align 8
  store i1 %C, ptr %A, align 1
  ret void
}

declare void @insertelt_nxv8f32_imm(ptr, float)

declare void @insertelt_nxv1f64_0(ptr, double)

declare void @insertelt_nxv1f64_imm(ptr, double)

declare void @insertelt_nxv1f64_idx(ptr, double, i32)
