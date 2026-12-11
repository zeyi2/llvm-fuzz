; isel-diff-config: -mtriple=riscv64 -target-abi lp64d -verify-machineinstrs -mattr=+f,+d,+zfbfmin,+zvfbfmin,+v,+zicond -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x float> zeroinitializer
@G.1 = global <4 x i32> splat (i32 -2147483648)
@G.2 = global i1 true

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %I = insertelement <4 x i32> splat (i32 65536), i32 65536, i8 127
  %A = alloca <8 x i8>, align 8
  store <8 x i8> poison, ptr %A, align 8
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %B = srem <8 x i8> splat (i8 16), splat (i8 42)
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  %S = shufflevector <4 x i32> splat (i32 42), <4 x i32> %I, <4 x i32> poison
  store <8 x i8> %B, ptr %A, align 8
  store <4 x i32> %I, ptr @G.1, align 16
  store <4 x i32> %S, ptr @G.1, align 16
  ret <vscale x 8 x bfloat> %splat
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %B = lshr i64 0, 42
  %C = fcmp ogt bfloat +qnan, +inf
  store i1 %C, ptr @G.2, align 1
  store i64 %B, ptr poison, align 4
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %A = alloca <4 x i1>, align 1
  %L2 = load <4 x i32>, ptr %A, align 16
  %C4 = icmp ugt <4 x i32> %L2, splat (i32 1)
  %L = load <4 x i32>, ptr %A, align 16
  store <4 x i1> poison, ptr %A, align 1
  %LGV = load <4 x float>, ptr @G, align 16
  %B = urem <4 x i32> %L, splat (i32 -2147483648)
  %C = fcmp uno <4 x float> splat (float +inf), %LGV
  store <4 x i1> %C, ptr %A, align 1
  store <4 x i32> %B, ptr poison, align 16
  store <4 x i1> %C4, ptr poison, align 1
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)
}
