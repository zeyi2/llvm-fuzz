; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zihintpause -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <2 x i64> splat (i64 9223372036854775807)
@G.1 = global double 0.000000e+00
@G.2 = global i1 false

declare <vscale x 8 x i7> @vadd_vx_nxv8i7(<vscale x 8 x i7>, i7 signext, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 1 x i8> @vadd_vv_nxv1i8(<vscale x 1 x i8>, <vscale x 1 x i8>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i8> @vadd_vv_nxv1i8_unmasked(<vscale x 1 x i8>, <vscale x 1 x i8>, i32 zeroext)

declare <vscale x 1 x i8> @vadd_vx_nxv1i8(<vscale x 1 x i8>, i8, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i8> @vadd_vx_nxv1i8_commute(<vscale x 1 x i8>, i8, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i8> @vadd_vx_nxv1i8_unmasked(<vscale x 1 x i8>, i8, i32 zeroext)

declare <vscale x 1 x i8> @vadd_vi_nxv1i8(<vscale x 1 x i8>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i8> @vadd_vi_nxv1i8_unmasked(<vscale x 1 x i8>, i32 zeroext)

declare <vscale x 2 x i8> @vadd_vv_nxv2i8(<vscale x 2 x i8>, <vscale x 2 x i8>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i8> @vadd_vv_nxv2i8_unmasked(<vscale x 2 x i8>, <vscale x 2 x i8>, i32 zeroext)

declare <vscale x 2 x i8> @vadd_vx_nxv2i8(<vscale x 2 x i8>, i8, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i8> @vadd_vx_nxv2i8_unmasked(<vscale x 2 x i8>, i8, i32 zeroext)

declare <vscale x 2 x i8> @vadd_vi_nxv2i8(<vscale x 2 x i8>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i8> @vadd_vi_nxv2i8_unmasked(<vscale x 2 x i8>, i32 zeroext)

declare <vscale x 3 x i8> @vadd_vv_nxv3i8(<vscale x 3 x i8>, <vscale x 3 x i8>, <vscale x 3 x i1>, i32 zeroext)

declare <vscale x 3 x i8> @vadd_vv_nxv3i8_unmasked(<vscale x 3 x i8>, <vscale x 3 x i8>, i32 zeroext)

declare <vscale x 3 x i8> @vadd_vx_nxv3i8(<vscale x 3 x i8>, i8, <vscale x 3 x i1>, i32 zeroext)

declare <vscale x 3 x i8> @vadd_vx_nxv3i8_unmasked(<vscale x 3 x i8>, i8, i32 zeroext)

declare <vscale x 3 x i8> @vadd_vi_nxv3i8(<vscale x 3 x i8>, <vscale x 3 x i1>, i32 zeroext)

declare <vscale x 3 x i8> @vadd_vi_nxv3i8_unmasked(<vscale x 3 x i8>, i32 zeroext)

declare <vscale x 4 x i8> @vadd_vv_nxv4i8(<vscale x 4 x i8>, <vscale x 4 x i8>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i8> @vadd_vv_nxv4i8_unmasked(<vscale x 4 x i8>, <vscale x 4 x i8>, i32 zeroext)

declare <vscale x 4 x i8> @vadd_vx_nxv4i8(<vscale x 4 x i8>, i8, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i8> @vadd_vx_nxv4i8_unmasked(<vscale x 4 x i8>, i8, i32 zeroext)

declare <vscale x 4 x i8> @vadd_vi_nxv4i8(<vscale x 4 x i8>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i8> @vadd_vi_nxv4i8_unmasked(<vscale x 4 x i8>, i32 zeroext)

declare <vscale x 8 x i8> @vadd_vv_nxv8i8(<vscale x 8 x i8>, <vscale x 8 x i8>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i8> @vadd_vv_nxv8i8_unmasked(<vscale x 8 x i8>, <vscale x 8 x i8>, i32 zeroext)

declare <vscale x 8 x i8> @vadd_vx_nxv8i8(<vscale x 8 x i8>, i8, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i8> @vadd_vx_nxv8i8_unmasked(<vscale x 8 x i8>, i8, i32 zeroext)

declare <vscale x 8 x i8> @vadd_vi_nxv8i8(<vscale x 8 x i8>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i8> @vadd_vi_nxv8i8_unmasked(<vscale x 8 x i8>, i32 zeroext)

declare <vscale x 16 x i8> @vadd_vv_nxv16i8(<vscale x 16 x i8>, <vscale x 16 x i8>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i8> @vadd_vv_nxv16i8_unmasked(<vscale x 16 x i8>, <vscale x 16 x i8>, i32 zeroext)

declare <vscale x 16 x i8> @vadd_vx_nxv16i8(<vscale x 16 x i8>, i8, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i8> @vadd_vx_nxv16i8_unmasked(<vscale x 16 x i8>, i8, i32 zeroext)

declare <vscale x 16 x i8> @vadd_vi_nxv16i8(<vscale x 16 x i8>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i8> @vadd_vi_nxv16i8_unmasked(<vscale x 16 x i8>, i32 zeroext)

declare <vscale x 32 x i8> @vadd_vv_nxv32i8(<vscale x 32 x i8>, <vscale x 32 x i8>, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i8> @vadd_vv_nxv32i8_unmasked(<vscale x 32 x i8>, <vscale x 32 x i8>, i32 zeroext)

declare <vscale x 32 x i8> @vadd_vx_nxv32i8(<vscale x 32 x i8>, i8, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i8> @vadd_vx_nxv32i8_unmasked(<vscale x 32 x i8>, i8, i32 zeroext)

declare <vscale x 32 x i8> @vadd_vi_nxv32i8(<vscale x 32 x i8>, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i8> @vadd_vi_nxv32i8_unmasked(<vscale x 32 x i8>, i32 zeroext)

declare <vscale x 64 x i8> @vadd_vv_nxv64i8(<vscale x 64 x i8>, <vscale x 64 x i8>, <vscale x 64 x i1>, i32 zeroext)

declare <vscale x 64 x i8> @vadd_vv_nxv64i8_unmasked(<vscale x 64 x i8>, <vscale x 64 x i8>, i32 zeroext)

declare <vscale x 64 x i8> @vadd_vx_nxv64i8(<vscale x 64 x i8>, i8, <vscale x 64 x i1>, i32 zeroext)

declare <vscale x 64 x i8> @vadd_vx_nxv64i8_unmasked(<vscale x 64 x i8>, i8, i32 zeroext)

declare <vscale x 64 x i8> @vadd_vi_nxv64i8(<vscale x 64 x i8>, <vscale x 64 x i1>, i32 zeroext)

declare <vscale x 64 x i8> @vadd_vi_nxv64i8_unmasked(<vscale x 64 x i8>, i32 zeroext)

declare <vscale x 128 x i8> @vadd_vi_nxv128i8(<vscale x 128 x i8>, <vscale x 128 x i1>, i32 zeroext)

define <vscale x 128 x i8> @vadd_vi_nxv128i8_unmasked(<vscale x 128 x i8> %va, i32 zeroext %evl) {
  %v = add <vscale x 128 x i8> %va, splat (i8 -1)
  %B = mul <vscale x 128 x i8> %v, splat (i8 42)
  ret <vscale x 128 x i8> %B
}

declare <vscale x 1 x i16> @vadd_vv_nxv1i16(<vscale x 1 x i16>, <vscale x 1 x i16>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i16> @vadd_vv_nxv1i16_unmasked(<vscale x 1 x i16>, <vscale x 1 x i16>, i32 zeroext)

declare <vscale x 1 x i16> @vadd_vx_nxv1i16(<vscale x 1 x i16>, i16, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i16> @vadd_vx_nxv1i16_unmasked(<vscale x 1 x i16>, i16, i32 zeroext)

declare <vscale x 1 x i16> @vadd_vi_nxv1i16(<vscale x 1 x i16>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i16> @vadd_vi_nxv1i16_unmasked(<vscale x 1 x i16>, i32 zeroext)

declare <vscale x 2 x i16> @vadd_vv_nxv2i16(<vscale x 2 x i16>, <vscale x 2 x i16>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i16> @vadd_vv_nxv2i16_unmasked(<vscale x 2 x i16>, <vscale x 2 x i16>, i32 zeroext)

declare <vscale x 2 x i16> @vadd_vx_nxv2i16(<vscale x 2 x i16>, i16, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i16> @vadd_vx_nxv2i16_unmasked(<vscale x 2 x i16>, i16, i32 zeroext)

declare <vscale x 2 x i16> @vadd_vi_nxv2i16(<vscale x 2 x i16>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i16> @vadd_vi_nxv2i16_unmasked(<vscale x 2 x i16>, i32 zeroext)

declare <vscale x 4 x i16> @vadd_vv_nxv4i16(<vscale x 4 x i16>, <vscale x 4 x i16>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i16> @vadd_vv_nxv4i16_unmasked(<vscale x 4 x i16>, <vscale x 4 x i16>, i32 zeroext)

declare <vscale x 4 x i16> @vadd_vx_nxv4i16(<vscale x 4 x i16>, i16, <vscale x 4 x i1>, i32 zeroext)

define <vscale x 4 x i16> @vadd_vx_nxv4i16_unmasked(<vscale x 4 x i16> %va, i16 %b, i32 zeroext %evl) {
  %A = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A, align 16
  %LGV = load <2 x i64>, ptr @G, align 16
  %B = srem <2 x i64> splat (i64 -1), %LGV
  %elt.head = insertelement <vscale x 4 x i16> poison, i16 %b, i32 0
  %vb = shufflevector <vscale x 4 x i16> %elt.head, <vscale x 4 x i16> poison, <vscale x 4 x i32> zeroinitializer
  %v = add <vscale x 4 x i16> %va, %vb
  store <2 x i64> %B, ptr %A, align 16
  ret <vscale x 4 x i16> %v
}

declare <vscale x 4 x i16> @vadd_vi_nxv4i16(<vscale x 4 x i16>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i16> @vadd_vi_nxv4i16_unmasked(<vscale x 4 x i16>, i32 zeroext)

declare <vscale x 8 x i16> @vadd_vv_nxv8i16(<vscale x 8 x i16>, <vscale x 8 x i16>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i16> @vadd_vv_nxv8i16_unmasked(<vscale x 8 x i16>, <vscale x 8 x i16>, i32 zeroext)

declare <vscale x 8 x i16> @vadd_vx_nxv8i16(<vscale x 8 x i16>, i16, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i16> @vadd_vx_nxv8i16_unmasked(<vscale x 8 x i16>, i16, i32 zeroext)

define <vscale x 8 x i16> @vadd_vi_nxv8i16(<vscale x 8 x i16> %va, <vscale x 8 x i1> %m, i32 zeroext %evl) {
  %LGV = load double, ptr @G.1, align 8
  %v = add <vscale x 8 x i16> %va, splat (i16 -1)
  %C = fcmp ogt double %LGV, 1.000000e+00
  store i1 %C, ptr poison, align 1
  ret <vscale x 8 x i16> %v
}

declare <vscale x 8 x i16> @vadd_vi_nxv8i16_unmasked(<vscale x 8 x i16>, i32 zeroext)

declare <vscale x 16 x i16> @vadd_vv_nxv16i16(<vscale x 16 x i16>, <vscale x 16 x i16>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i16> @vadd_vv_nxv16i16_unmasked(<vscale x 16 x i16>, <vscale x 16 x i16>, i32 zeroext)

declare <vscale x 16 x i16> @vadd_vx_nxv16i16(<vscale x 16 x i16>, i16, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i16> @vadd_vx_nxv16i16_unmasked(<vscale x 16 x i16>, i16, i32 zeroext)

declare <vscale x 16 x i16> @vadd_vi_nxv16i16(<vscale x 16 x i16>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i16> @vadd_vi_nxv16i16_unmasked(<vscale x 16 x i16>, i32 zeroext)

declare <vscale x 32 x i16> @vadd_vv_nxv32i16(<vscale x 32 x i16>, <vscale x 32 x i16>, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i16> @vadd_vv_nxv32i16_unmasked(<vscale x 32 x i16>, <vscale x 32 x i16>, i32 zeroext)

declare <vscale x 32 x i16> @vadd_vx_nxv32i16(<vscale x 32 x i16>, i16, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i16> @vadd_vx_nxv32i16_unmasked(<vscale x 32 x i16>, i16, i32 zeroext)

declare <vscale x 32 x i16> @vadd_vi_nxv32i16(<vscale x 32 x i16>, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i16> @vadd_vi_nxv32i16_unmasked(<vscale x 32 x i16>, i32 zeroext)

declare <vscale x 1 x i32> @vadd_vv_nxv1i32(<vscale x 1 x i32>, <vscale x 1 x i32>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i32> @vadd_vv_nxv1i32_unmasked(<vscale x 1 x i32>, <vscale x 1 x i32>, i32 zeroext)

declare <vscale x 1 x i32> @vadd_vx_nxv1i32(<vscale x 1 x i32>, i32, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i32> @vadd_vx_nxv1i32_unmasked(<vscale x 1 x i32>, i32, i32 zeroext)

declare <vscale x 1 x i32> @vadd_vi_nxv1i32(<vscale x 1 x i32>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i32> @vadd_vi_nxv1i32_unmasked(<vscale x 1 x i32>, i32 zeroext)

declare <vscale x 2 x i32> @vadd_vv_nxv2i32(<vscale x 2 x i32>, <vscale x 2 x i32>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i32> @vadd_vv_nxv2i32_unmasked(<vscale x 2 x i32>, <vscale x 2 x i32>, i32 zeroext)

define <vscale x 2 x i32> @vadd_vx_nxv2i32(<vscale x 2 x i32> %va, i32 %b, <vscale x 2 x i1> %m, i32 zeroext %evl) {
  %elt.head = insertelement <vscale x 2 x i32> poison, i32 %b, i32 0
  %vb = shufflevector <vscale x 2 x i32> %elt.head, <vscale x 2 x i32> poison, <vscale x 2 x i32> zeroinitializer
  %B = udiv i1 true, false
  %v = add <vscale x 2 x i32> %va, %vb
  store i1 %B, ptr @G.2, align 1
  ret <vscale x 2 x i32> %v
}

declare <vscale x 2 x i32> @vadd_vx_nxv2i32_unmasked(<vscale x 2 x i32>, i32, i32 zeroext)

declare <vscale x 2 x i32> @vadd_vi_nxv2i32(<vscale x 2 x i32>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i32> @vadd_vi_nxv2i32_unmasked(<vscale x 2 x i32>, i32 zeroext)

declare <vscale x 4 x i32> @vadd_vv_nxv4i32(<vscale x 4 x i32>, <vscale x 4 x i32>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i32> @vadd_vv_nxv4i32_unmasked(<vscale x 4 x i32>, <vscale x 4 x i32>, i32 zeroext)

declare <vscale x 4 x i32> @vadd_vx_nxv4i32(<vscale x 4 x i32>, i32, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i32> @vadd_vx_nxv4i32_unmasked(<vscale x 4 x i32>, i32, i32 zeroext)

declare <vscale x 4 x i32> @vadd_vi_nxv4i32(<vscale x 4 x i32>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i32> @vadd_vi_nxv4i32_unmasked(<vscale x 4 x i32>, i32 zeroext)

declare <vscale x 8 x i32> @vadd_vv_nxv8i32(<vscale x 8 x i32>, <vscale x 8 x i32>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i32> @vadd_vv_nxv8i32_unmasked(<vscale x 8 x i32>, <vscale x 8 x i32>, i32 zeroext)

declare <vscale x 8 x i32> @vadd_vx_nxv8i32(<vscale x 8 x i32>, i32, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i32> @vadd_vx_nxv8i32_unmasked(<vscale x 8 x i32>, i32, i32 zeroext)

declare <vscale x 8 x i32> @vadd_vi_nxv8i32(<vscale x 8 x i32>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i32> @vadd_vi_nxv8i32_unmasked(<vscale x 8 x i32>, i32 zeroext)

declare <vscale x 16 x i32> @vadd_vv_nxv16i32(<vscale x 16 x i32>, <vscale x 16 x i32>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i32> @vadd_vv_nxv16i32_unmasked(<vscale x 16 x i32>, <vscale x 16 x i32>, i32 zeroext)

declare <vscale x 16 x i32> @vadd_vx_nxv16i32(<vscale x 16 x i32>, i32, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i32> @vadd_vx_nxv16i32_unmasked(<vscale x 16 x i32>, i32, i32 zeroext)

declare <vscale x 16 x i32> @vadd_vi_nxv16i32(<vscale x 16 x i32>, <vscale x 16 x i1>, i32 zeroext)

declare <vscale x 16 x i32> @vadd_vi_nxv16i32_unmasked(<vscale x 16 x i32>, i32 zeroext)

declare <vscale x 32 x i32> @vadd_vi_nxv32i32(<vscale x 32 x i32>, <vscale x 32 x i1>, i32 zeroext)

declare <vscale x 32 x i32> @vadd_vi_nxv32i32_unmasked(<vscale x 32 x i32>, i32 zeroext)

declare <vscale x 32 x i32> @vadd_vi_nxv32i32_evl_nx8(<vscale x 32 x i32>, <vscale x 32 x i1>)

; Function Attrs: vscale_range(2,1024)
declare <vscale x 32 x i32> @vadd_vi_nxv32i32_evl_nx16(<vscale x 32 x i32>, <vscale x 32 x i1>) #0

declare <vscale x 1 x i64> @vadd_vv_nxv1i64(<vscale x 1 x i64>, <vscale x 1 x i64>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i64> @vadd_vv_nxv1i64_unmasked(<vscale x 1 x i64>, <vscale x 1 x i64>, i32 zeroext)

declare <vscale x 1 x i64> @vadd_vx_nxv1i64(<vscale x 1 x i64>, i64, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i64> @vadd_vx_nxv1i64_unmasked(<vscale x 1 x i64>, i64, i32 zeroext)

declare <vscale x 1 x i64> @vadd_vi_nxv1i64(<vscale x 1 x i64>, <vscale x 1 x i1>, i32 zeroext)

declare <vscale x 1 x i64> @vadd_vi_nxv1i64_unmasked(<vscale x 1 x i64>, i32 zeroext)

declare <vscale x 2 x i64> @vadd_vv_nxv2i64(<vscale x 2 x i64>, <vscale x 2 x i64>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i64> @vadd_vv_nxv2i64_unmasked(<vscale x 2 x i64>, <vscale x 2 x i64>, i32 zeroext)

declare <vscale x 2 x i64> @vadd_vx_nxv2i64(<vscale x 2 x i64>, i64, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i64> @vadd_vx_nxv2i64_unmasked(<vscale x 2 x i64>, i64, i32 zeroext)

declare <vscale x 2 x i64> @vadd_vi_nxv2i64(<vscale x 2 x i64>, <vscale x 2 x i1>, i32 zeroext)

declare <vscale x 2 x i64> @vadd_vi_nxv2i64_unmasked(<vscale x 2 x i64>, i32 zeroext)

declare <vscale x 4 x i64> @vadd_vv_nxv4i64(<vscale x 4 x i64>, <vscale x 4 x i64>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i64> @vadd_vv_nxv4i64_unmasked(<vscale x 4 x i64>, <vscale x 4 x i64>, i32 zeroext)

declare <vscale x 4 x i64> @vadd_vx_nxv4i64(<vscale x 4 x i64>, i64, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i64> @vadd_vx_nxv4i64_unmasked(<vscale x 4 x i64>, i64, i32 zeroext)

declare <vscale x 4 x i64> @vadd_vi_nxv4i64(<vscale x 4 x i64>, <vscale x 4 x i1>, i32 zeroext)

declare <vscale x 4 x i64> @vadd_vi_nxv4i64_unmasked(<vscale x 4 x i64>, i32 zeroext)

declare <vscale x 8 x i64> @vadd_vv_nxv8i64(<vscale x 8 x i64>, <vscale x 8 x i64>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i64> @vadd_vv_nxv8i64_unmasked(<vscale x 8 x i64>, <vscale x 8 x i64>, i32 zeroext)

declare <vscale x 8 x i64> @vadd_vx_nxv8i64(<vscale x 8 x i64>, i64, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i64> @vadd_vx_nxv8i64_unmasked(<vscale x 8 x i64>, i64, i32 zeroext)

declare <vscale x 8 x i64> @vadd_vi_nxv8i64(<vscale x 8 x i64>, <vscale x 8 x i1>, i32 zeroext)

declare <vscale x 8 x i64> @vadd_vi_nxv8i64_unmasked(<vscale x 8 x i64>, i32 zeroext)

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.vscale.i32() #1

attributes #0 = { vscale_range(2,1024) }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
