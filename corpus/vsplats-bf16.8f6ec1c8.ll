; isel-diff-config: -mtriple=riscv32 -target-abi ilp32d -verify-machineinstrs -mattr=+f,+d,+zfbfmin,+zvfbfmin,+v -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global half 0.000000e+00
@G.2 = global <8 x i8> splat (i8 1)
@G.3 = global i128 -1

declare <vscale x 8 x bfloat> @vsplat_nxv8bf16(bfloat)

define <vscale x 8 x bfloat> @vsplat_zero_nxv8bf16() {
  %LGV4 = load i128, ptr @G.3, align 4
  %A3 = alloca <8 x i8>, align 8
  %L = load i64, ptr %A3, align 4
  store <8 x i8> poison, ptr %A3, align 8
  %LGV1 = load <8 x i8>, ptr @G.2, align 8
  %A = alloca half, align 2
  store half poison, ptr %A, align 2
  %B6 = xor i64 %L, -1
  %G = getelementptr i128, ptr %A, i128 %LGV4
  %B2 = and <8 x i8> splat (i8 127), %LGV1
  %B = fmul half 4.200000e+01, 5.960460e-08
  store half %B, ptr %G, align 2
  store <8 x i8> %B2, ptr %A3, align 8
  store i64 %B6, ptr %G, align 4
  ret <vscale x 8 x bfloat> zeroinitializer
}

define <vscale x 8 x bfloat> @vsplat_negzero_nxv8bf16() {
  %A13 = alloca ptr, align 8
  store ptr poison, ptr %A13, align 8
  %A9 = alloca ptr, align 8
  store ptr poison, ptr %A9, align 8
  %A7 = alloca i1, align 1
  store i1 true, ptr %A7, align 1
  %A = alloca i64, align 8
  store i64 4294967296, ptr %A, align 4
  %L = load i64, ptr %A, align 4
  switch i64 %L, label %SW_D [
    i64 6302933863141369904, label %SW_C
    i64 -3282417307005315915, label %SW_C1
    i64 -8292304740390918740, label %SW_C2
    i64 -3596841070920028952, label %SW_C3
    i64 -4685199885628819528, label %SW_C4
    i64 6940277421205251036, label %SW_C5
    i64 -5540636945570869790, label %SW_C6
  ]

BB:                                               ; preds = %SW_C5, %SW_C4, %SW_C3, %SW_C2, %SW_C1, %SW_C, %SW_D
  ret <vscale x 8 x bfloat> splat (bfloat -0.000000e+00)

SW_D:                                             ; preds = %SW_D, %0
  %LGV = load i1, ptr @G, align 1
  br i1 %LGV, label %SW_D, label %BB

SW_C:                                             ; preds = %0
  br label %BB

SW_C1:                                            ; preds = %0
  %G12 = getelementptr half, ptr %A9, i64 %L
  store ptr %G12, ptr %A13, align 8
  br label %BB

SW_C2:                                            ; preds = %SW_C2, %0
  %G = getelementptr ptr, ptr %A, i64 %L
  %L8 = load i1, ptr %A7, align 1
  store ptr %G, ptr %A9, align 8
  br i1 %L8, label %BB, label %SW_C2

SW_C3:                                            ; preds = %0
  br label %BB

SW_C4:                                            ; preds = %0
  br label %BB

SW_C5:                                            ; preds = %0
  br label %BB

SW_C6:                                            ; preds = %0
  ret <vscale x 8 x bfloat> splat (bfloat 4.200000e+01)
}
