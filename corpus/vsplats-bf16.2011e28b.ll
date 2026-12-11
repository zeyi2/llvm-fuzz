; isel-diff-config: -mtriple=riscv32 -target-abi ilp32d -verify-machineinstrs -mattr=+f,+d,+experimental-zvfbfa,+v -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %A = alloca <vscale x 8 x bfloat>, align 16
  store <vscale x 8 x bfloat> poison, ptr %A, align 16
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  %B = fadd <vscale x 8 x bfloat> %splat, splat (bfloat 4.200000e+01)
  store <vscale x 8 x bfloat> %B, ptr %A, align 16
  ret <vscale x 8 x bfloat> %splat
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV = load i1, ptr @G, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  ret <vscale x 8 x bfloat> zeroinitializer

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %A = alloca <4 x float>, align 16
  store <4 x float> poison, ptr %A, align 16
  %B = fdiv <4 x float> splat (float 1.000000e+00), splat (float 4.200000e+01)
  store <4 x float> %B, ptr %A, align 16
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
