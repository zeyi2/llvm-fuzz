; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+zfh,+zvfh,+zbb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

declare void @insertelt_nxv4f16_0(ptr, half)

declare void @insertelt_nxv4f16_imm(ptr, half)

declare void @insertelt_nxv4f16_idx(ptr, half, i32)

declare void @insertelt_nxv2f32_0(ptr, float)

declare void @insertelt_nxv2f32_imm(ptr, float)

define void @insertelt_nxv2f32_idx(ptr %p, float %elt, i32 %idx) {
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %T
  %v = load <vscale x 2 x float>, ptr %p, align 8
  %r = insertelement <vscale x 2 x float> %v, float %elt, i32 %idx
  store <vscale x 2 x float> %r, ptr %p, align 8
  ret void

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  ret void
}

declare void @insertelt_nxv8f32_imm(ptr, float)

declare void @insertelt_nxv1f64_0(ptr, double)

declare void @insertelt_nxv1f64_imm(ptr, double)

declare void @insertelt_nxv1f64_idx(ptr, double, i32)
