; isel-diff-config: -mtriple=riscv64 -mattr=+zhinx -O1 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global b64 poison
@G.1 = global i64 1
@G.2 = global <4 x i1> splat (i1 true)
@G.3 = global half 5.960460e-08
@G.4 = global half 6.550400e+04
@G.5 = global i1 true
@G.6 = global i32 0
@G.7 = global i32 0

declare <4 x b32> @test_bitinsert_v4i8_const(<4 x b32>, <4 x i8>)

define <4 x b32> @test_bitinsert_v4i8_var(<4 x b32> %base, <4 x i8> %val, <4 x i32> %off) {
  %C = fcmp ugt <4 x float> splat (float 1.000000e+00), zeroinitializer
  %result = bitinsert <4 x b32> %base, <4 x i8> %val, <4 x i32> %off
  store <4 x i1> %C, ptr @G.2, align 1
  ret <4 x b32> %result
}

define <2 x b64> @test_bitinsert_v2f32(<2 x b64> %base, <2 x float> %val) {
  %LGV2 = load i32, ptr @G.6, align 4
  %LGV1 = load i64, ptr @G.1, align 4
  %B = lshr i32 -1, %LGV2
  %LGV = load b64, ptr @G, align 4
  %result = bitinsert <2 x b64> %base, <2 x float> %val, <2 x i32> <i32 0, i32 32>
  %I = insertelement <2 x b64> %result, b64 %LGV, i64 %LGV1
  store i32 %B, ptr @G.7, align 4
  ret <2 x b64> %I
}

define <2 x b64> @test_bitinsert_v2ptr(<2 x b64> %base, <2 x ptr> %val) {
  %LGV1 = load half, ptr @G.4, align 2
  %LGV = load half, ptr @G.3, align 2
  %C = fcmp oge half %LGV, %LGV1
  %result = bitinsert <2 x b64> %base, <2 x ptr> %val, <2 x i32> zeroinitializer
  store i1 %C, ptr @G.5, align 1
  ret <2 x b64> %result
}

declare <2 x b128> @test_bitinsert_v2ptr_b128(<2 x b128>, <2 x ptr>)

define <16 x b8> @test_bitinsert_v16i4_var(<16 x b8> %base, <16 x i4> %val, <16 x i32> %off) {
  %B = udiv <16 x i4> %val, %val
  %result = bitinsert <16 x b8> %base, <16 x i4> %val, <16 x i32> %off
  store <16 x i4> %B, ptr poison, align 8
  ret <16 x b8> %result
}
