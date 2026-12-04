; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+xsfvqmaccdod,+zdinx -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 65536)
@G.1 = global <4 x i32> splat (i32 2147483647)
@G.2 = global i32 42
@G.3 = global i1 false
@G.4 = global i16 0
@G.5 = global i1 false
@G.6 = global bfloat +qnan
@G.7 = global i1 true

; Function Attrs: nounwind
declare <vscale x 2 x i32> @intrinsic_vqmaccu_2x8x2_tu_i32m1(<vscale x 2 x i32>, <vscale x 8 x i8>, <vscale x 8 x i8>, i32) #0

; Function Attrs: nounwind
define <vscale x 2 x i32> @intrinsic_vqmaccu_2x8x2_ta_i32m1(<vscale x 2 x i32> %0, <vscale x 8 x i8> %1, <vscale x 8 x i8> %2, i32 %3) #0 {
entry:
  %LGV2 = load bfloat, ptr @G.6, align 2
  %LGV1 = load i16, ptr @G.4, align 2
  %LGV = load i32, ptr @G.2, align 4
  %a = call <vscale x 2 x i32> @llvm.riscv.sf.vqmaccu.2x8x2.nxv2i32.nxv8i8.nxv8i8.i32(<vscale x 2 x i32> %0, <vscale x 8 x i8> %1, <vscale x 8 x i8> %2, i32 %3, i32 3)
  %E = extractelement <vscale x 2 x i32> %a, i32 %LGV
  %C = icmp sle i16 -32768, %LGV1
  store i32 %E, ptr @G.2, align 4
  %C3 = fcmp oge bfloat 9.183550e-41, %LGV2
  store i1 %C, ptr @G.5, align 1
  store i1 %C3, ptr @G.7, align 1
  ret <vscale x 2 x i32> %a
}

; Function Attrs: nounwind
define <vscale x 4 x i32> @intrinsic_vqmaccu_2x8x2_tu_i32m2(<vscale x 4 x i32> %0, <vscale x 8 x i8> %1, <vscale x 16 x i8> %2, i32 %3) #0 {
entry:
  %C = fcmp ult float 1.401300e-45, 0.000000e+00
  %a = call <vscale x 4 x i32> @llvm.riscv.sf.vqmaccu.2x8x2.nxv4i32.nxv8i8.nxv16i8.i32(<vscale x 4 x i32> %0, <vscale x 8 x i8> %1, <vscale x 16 x i8> %2, i32 %3, i32 2)
  store i1 %C, ptr @G.3, align 1
  ret <vscale x 4 x i32> %a
}

; Function Attrs: nounwind
declare <vscale x 4 x i32> @intrinsic_vqmaccu_2x8x2_ta_i32m2(<vscale x 4 x i32>, <vscale x 8 x i8>, <vscale x 16 x i8>, i32) #0

; Function Attrs: nounwind
define <vscale x 8 x i32> @intrinsic_vqmaccu_2x8x2_tu_i32m4(<vscale x 8 x i32> %0, <vscale x 8 x i8> %1, <vscale x 32 x i8> %2, i32 %3) #0 {
entry:
  %a = call <vscale x 8 x i32> @llvm.riscv.sf.vqmaccu.2x8x2.nxv8i32.nxv8i8.nxv32i8.i32(<vscale x 8 x i32> %0, <vscale x 8 x i8> %1, <vscale x 32 x i8> %2, i32 %3, i32 2)
  %C = icmp sle <4 x i32> splat (i32 -2147483648), splat (i32 2147483647)
  store <4 x i1> %C, ptr poison, align 1
  ret <vscale x 8 x i32> %a
}

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vqmaccu_2x8x2_ta_i32m4(<vscale x 8 x i32>, <vscale x 8 x i8>, <vscale x 32 x i8>, i32) #0

; Function Attrs: nounwind
declare <vscale x 16 x i32> @intrinsic_vqmaccu_2x8x2_tu_i32m8(<vscale x 16 x i32>, <vscale x 8 x i8>, <vscale x 64 x i8>, i32) #0

; Function Attrs: nounwind
define <vscale x 16 x i32> @intrinsic_vqmaccu_2x8x2_ta_i32m8(<vscale x 16 x i32> %0, <vscale x 8 x i8> %1, <vscale x 64 x i8> %2, i32 %3) #0 {
entry:
  %LGV = load <4 x i32>, ptr @G, align 16
  %B = or <4 x i32> splat (i32 65536), %LGV
  %a = call <vscale x 16 x i32> @llvm.riscv.sf.vqmaccu.2x8x2.nxv16i32.nxv8i8.nxv64i8.i32(<vscale x 16 x i32> %0, <vscale x 8 x i8> %1, <vscale x 64 x i8> %2, i32 %3, i32 3)
  store <4 x i32> %B, ptr @G.1, align 16
  ret <vscale x 16 x i32> %a
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 16 x i32> @llvm.riscv.sf.vqmaccu.2x8x2.nxv16i32.nxv8i8.nxv64i8.i32(<vscale x 16 x i32>, <vscale x 8 x i8>, <vscale x 64 x i8>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x i32> @llvm.riscv.sf.vqmaccu.2x8x2.nxv2i32.nxv8i8.nxv8i8.i32(<vscale x 2 x i32>, <vscale x 8 x i8>, <vscale x 8 x i8>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i32> @llvm.riscv.sf.vqmaccu.2x8x2.nxv4i32.nxv8i8.nxv16i8.i32(<vscale x 4 x i32>, <vscale x 8 x i8>, <vscale x 16 x i8>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x i32> @llvm.riscv.sf.vqmaccu.2x8x2.nxv8i32.nxv8i8.nxv32i8.i32(<vscale x 8 x i32>, <vscale x 8 x i8>, <vscale x 32 x i8>, i32, i32 immarg) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(none) }
