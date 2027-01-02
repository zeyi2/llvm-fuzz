; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+zfh,+zvfh,+m,+zvkb -O3 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 -1
@G.1 = global i32 -1
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global ptr poison

declare void @insertelt_nxv4f16_0(ptr, half)

declare void @insertelt_nxv4f16_imm(ptr, half)

declare void @insertelt_nxv4f16_idx(ptr, half, i32)

define void @insertelt_nxv2f32_0(ptr %p, float %elt) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %v = load <vscale x 2 x float>, ptr %p, align 8
  %r = insertelement <vscale x 2 x float> %v, float %elt, i32 0
  store <vscale x 2 x float> %r, ptr %p, align 8
  %C = fcmp ueq float %elt, 1.401300e-45
  store i1 %C, ptr %A, align 1
  ret void
}

declare void @insertelt_nxv2f32_imm(ptr, float)

define void @insertelt_nxv2f32_idx(ptr %p, float %elt, i32 %idx) {
  %C = fcmp ole float +qnan, %elt
  %v = load <vscale x 2 x float>, ptr %p, align 8
  %r = insertelement <vscale x 2 x float> %v, float %elt, i32 %idx
  store <vscale x 2 x float> %r, ptr %p, align 8
  store i1 %C, ptr @G.2, align 1
  ret void
}

define void @insertelt_nxv8f32_imm(ptr %p, float %elt) {
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV1 = load i32, ptr @G.1, align 4
  %LGV = load i32, ptr @G, align 4
  %v = load <vscale x 8 x float>, ptr %p, align 32
  %r = insertelement <vscale x 8 x float> %v, float %elt, i32 3
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  %C = icmp eq i32 %LGV, %LGV1
  store <vscale x 8 x float> %r, ptr %p, align 32
  store i1 %C, ptr @G.2, align 1
  ret void

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

define void @insertelt_nxv1f64_0(ptr %p, double %elt) {
  %v = load <vscale x 1 x double>, ptr %p, align 8
  %r = insertelement <vscale x 1 x double> %v, double %elt, i32 0
  %G = getelementptr i1, ptr %p, i1 false
  store <vscale x 1 x double> %r, ptr %p, align 8
  store ptr %G, ptr @G.4, align 8
  ret void
}

declare void @insertelt_nxv1f64_imm(ptr, double)

declare void @insertelt_nxv1f64_idx(ptr, double, i32)
