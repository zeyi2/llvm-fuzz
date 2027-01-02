; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zfh,+zvfh,+m -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 0
@G.1 = global double 1.000000e+00

define void @insertelt_nxv4f16_0(ptr %p, half %elt) {
  %A = alloca i8, align 1
  store i8 poison, ptr %A, align 1
  %LGV = load i8, ptr @G, align 1
  %v = load <vscale x 4 x half>, ptr %p, align 8
  %r = insertelement <vscale x 4 x half> %v, half %elt, i32 0
  %B = sdiv i8 %LGV, 1
  store <vscale x 4 x half> %r, ptr %p, align 8
  store i8 %B, ptr %A, align 1
  ret void
}

declare void @insertelt_nxv4f16_imm(ptr, half)

declare void @insertelt_nxv4f16_idx(ptr, half, i32)

declare void @insertelt_nxv2f32_0(ptr, float)

declare void @insertelt_nxv2f32_imm(ptr, float)

declare void @insertelt_nxv2f32_idx(ptr, float, i32)

declare void @insertelt_nxv8f32_imm(ptr, float)

declare void @insertelt_nxv1f64_0(ptr, double)

declare void @insertelt_nxv1f64_imm(ptr, double)

define void @insertelt_nxv1f64_idx(ptr %p, double %elt, i32 %idx) {
  %v = load <vscale x 1 x double>, ptr %p, align 8
  %r = insertelement <vscale x 1 x double> %v, double %elt, i32 %idx
  store <vscale x 1 x double> %r, ptr %p, align 8
  %E = extractelement <vscale x 1 x double> %r, i32 %idx
  store double %E, ptr @G.1, align 8
  ret void
}
