; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+zfh,+zvfh,+zicond -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 1
@G.1 = global i16 0
@G.2 = global float 4.200000e+01
@G.3 = global i1 true
@G.4 = global i32 0
@G.5 = global i128 170141183460469231731687303715884105727

declare void @insertelt_nxv4f16_0(ptr, half)

declare void @insertelt_nxv4f16_imm(ptr, half)

declare void @insertelt_nxv4f16_idx(ptr, half, i32)

declare void @insertelt_nxv2f32_0(ptr, float)

define void @insertelt_nxv2f32_imm(ptr %p, float %elt) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = icmp ne i32 0, -1
  %LGV = load i16, ptr @G, align 2
  %B1 = fdiv float %elt, %elt
  %B = or i16 %LGV, 256
  %v = load <vscale x 2 x float>, ptr %p, align 8
  %r = insertelement <vscale x 2 x float> %v, float %B1, i32 1
  store <vscale x 2 x float> %r, ptr %p, align 8
  store i16 %B, ptr @G.1, align 2
  store i1 %C, ptr %A, align 1
  ret void
}

define void @insertelt_nxv2f32_idx(ptr %p, float %elt, i32 %idx) {
  %LGV1 = load i32, ptr @G.4, align 4
  %LGV = load float, ptr @G.2, align 4
  %v = load <vscale x 2 x float>, ptr %p, align 8
  %r = insertelement <vscale x 2 x float> %v, float %elt, i32 %idx
  %C2 = icmp ule i32 %idx, %LGV1
  store <vscale x 2 x float> %r, ptr %p, align 8
  %C = fcmp one float %elt, %LGV
  store i1 %C, ptr @G.3, align 1
  store i1 %C2, ptr @G.3, align 1
  ret void
}

declare void @insertelt_nxv8f32_imm(ptr, float)

define void @insertelt_nxv1f64_0(ptr %p, double %elt) {
  %G = getelementptr <2 x i64>, ptr %p, i32 0
  %G3 = getelementptr i16, ptr %p, i8 0
  %C = fcmp uno float 0.000000e+00, 4.200000e+01
  %v = load <vscale x 1 x double>, ptr %p, align 8
  %B = or i128 0, 18446744073709551616
  %r = insertelement <vscale x 1 x double> %v, double %elt, i32 0
  store <vscale x 1 x double> %r, ptr %p, align 8
  store i1 %C, ptr poison, align 1
  store i128 %B, ptr %G3, align 4
  store ptr %G, ptr poison, align 8
  ret void
}

declare void @insertelt_nxv1f64_imm(ptr, double)

declare void @insertelt_nxv1f64_idx(ptr, double, i32)
