; isel-diff-config: -mtriple=riscv32 -target-abi ilp32d -verify-machineinstrs -mattr=+f,+d,+experimental-zvfbfa,+v,+zfh -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global half 0.000000e+00
@G.1 = global i1 true
@G.2 = global i1 true

define <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat %f) {
  %A = alloca <vscale x 8 x i1>, align 1
  %L = load i128, ptr %A, align 4
  store <vscale x 8 x i1> poison, ptr %A, align 1
  %head = insertelement <vscale x 8 x bfloat> poison, bfloat %f, i32 0
  %C = fcmp ole <vscale x 8 x bfloat> %head, splat (bfloat 9.183550e-41)
  switch i128 %L, label %SW_D [
    i128 17683773639282093000, label %SW_C
    i128 8622437870361123346, label %SW_C1
    i128 11555713930974831763, label %SW_C2
    i128 398031775562194983, label %SW_C3
    i128 15990271432037571019, label %SW_C4
    i128 11952326211260989317, label %SW_C5
    i128 3626111816086042811, label %SW_C6
    i128 22294100125317719, label %SW_C7
  ]

BB:                                               ; preds = %SW_C7, %SW_C4, %SW_C3, %SW_C2, %SW_C
  %splat = shufflevector <vscale x 8 x bfloat> %head, <vscale x 8 x bfloat> poison, <vscale x 8 x i32> zeroinitializer
  store <vscale x 8 x i1> %C, ptr %A, align 1
  ret <vscale x 8 x bfloat> %splat

SW_D:                                             ; preds = %0
  ret <vscale x 8 x bfloat> splat (bfloat 4.200000e+01)

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  ret <vscale x 8 x bfloat> %head

SW_C2:                                            ; preds = %SW_C2, %0
  %LGV = load i1, ptr @G.2, align 1
  br i1 %LGV, label %BB, label %SW_C2

SW_C3:                                            ; preds = %0
  br label %BB

SW_C4:                                            ; preds = %0
  br label %BB

SW_C5:                                            ; preds = %0
  ret <vscale x 8 x bfloat> splat (bfloat 1.000000e+00)

SW_C6:                                            ; preds = %0
  ret <vscale x 8 x bfloat> %head

SW_C7:                                            ; preds = %0
  br label %BB
}

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV = load half, ptr @G, align 2
  %C = fcmp ueq half +qnan, %LGV
  store i1 %C, ptr @G.1, align 1
  ret <vscale x 8 x bfloat> zeroinitializer
}

declare <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16()
