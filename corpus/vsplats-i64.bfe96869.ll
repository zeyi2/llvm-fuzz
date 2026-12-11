; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global float +inf
@G.2 = global i64 0
@G.3 = global i64 4294967296

declare <vscale x 8 x i64> @vsplat_nxv8i64_1()

declare <vscale x 8 x i64> @vsplat_nxv8i64_2()

declare <vscale x 8 x i64> @vsplat_nxv8i64_3()

declare <vscale x 8 x i64> @vsplat_nxv8i64_4()

define <vscale x 8 x i64> @vsplat_nxv8i64_5(i64 %a) {
  %LGV = load i64, ptr @G.2, align 4
  %head = insertelement <vscale x 8 x i64> poison, i64 %a, i32 0
  %splat = shufflevector <vscale x 8 x i64> %head, <vscale x 8 x i64> poison, <vscale x 8 x i32> zeroinitializer
  %B = sdiv i64 %a, %LGV
  store i64 %B, ptr @G.3, align 4
  ret <vscale x 8 x i64> %splat
}

define <vscale x 8 x i64> @vadd_vx_nxv8i64_6(<vscale x 8 x i64> %v) {
  %LGV = load i1, ptr @G, align 1
  %vret = add <vscale x 8 x i64> %v, splat (i64 2)
  %E = extractelement <vscale x 2 x float> splat (float +qnan), i1 %LGV
  store float %E, ptr @G.1, align 4
  ret <vscale x 8 x i64> %vret
}

declare <vscale x 8 x i64> @vadd_vx_nxv8i64_7(<vscale x 8 x i64>)

declare <vscale x 8 x i64> @vadd_vx_nxv8i64_8(<vscale x 8 x i64>)

declare <vscale x 8 x i64> @vadd_vx_nxv8i64_9(<vscale x 8 x i64>)

declare <vscale x 8 x i64> @vadd_vx_nxv8i64_10(<vscale x 8 x i64>)

declare <vscale x 8 x i64> @vadd_vx_nxv8i64_11(<vscale x 8 x i64>)

declare <vscale x 8 x i64> @vadd_vx_nxv8i64_12(<vscale x 8 x i64>, i64)

declare <vscale x 8 x i64> @vsplat_nxv8i64_13(i32)

declare <vscale x 8 x i64> @vsplat_nxv8i64_14(i32)
