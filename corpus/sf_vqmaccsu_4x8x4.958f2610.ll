; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+xsfvqmaccqoq,+zfinx -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 0
@G.1 = global <4 x i32> zeroinitializer
@G.2 = global <4 x i32> splat (i32 42)

; Function Attrs: nounwind
define <vscale x 2 x i32> @intrinsic_vqmaccsu_4x8x4_tu_i32m1(<vscale x 2 x i32> %0, <vscale x 8 x i8> %1, <vscale x 4 x i8> %2, i32 %3) #0 {
entry:
  %a = call <vscale x 2 x i32> @llvm.riscv.sf.vqmaccsu.4x8x4.nxv2i32.nxv8i8.nxv4i8.i32(<vscale x 2 x i32> %0, <vscale x 8 x i8> %1, <vscale x 4 x i8> %2, i32 %3, i32 2)
  %C = icmp sge <vscale x 2 x i32> %a, %0
  store <vscale x 2 x i1> %C, ptr poison, align 1
  ret <vscale x 2 x i32> %a
}

; Function Attrs: nounwind
declare <vscale x 2 x i32> @intrinsic_vqmaccsu_4x8x4_ta_i32m1(<vscale x 2 x i32>, <vscale x 8 x i8>, <vscale x 4 x i8>, i32) #0

; Function Attrs: nounwind
define <vscale x 4 x i32> @intrinsic_vqmaccsu_4x8x4_tu_i32m2(<vscale x 4 x i32> %0, <vscale x 8 x i8> %1, <vscale x 8 x i8> %2, i32 %3) #0 {
entry:
  %B = sub i8 -1, 0
  store i8 %B, ptr @G, align 1
  %a = call <vscale x 4 x i32> @llvm.riscv.sf.vqmaccsu.4x8x4.nxv4i32.nxv8i8.nxv8i8.i32(<vscale x 4 x i32> %0, <vscale x 8 x i8> %1, <vscale x 8 x i8> %2, i32 %3, i32 2)
  ret <vscale x 4 x i32> %a
}

; Function Attrs: nounwind
declare <vscale x 4 x i32> @intrinsic_vqmaccsu_4x8x4_ta_i32m2(<vscale x 4 x i32>, <vscale x 8 x i8>, <vscale x 8 x i8>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vqmaccsu_4x8x4_tu_i32m4(<vscale x 8 x i32>, <vscale x 8 x i8>, <vscale x 16 x i8>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x i32> @intrinsic_vqmaccsu_4x8x4_ta_i32m4(<vscale x 8 x i32>, <vscale x 8 x i8>, <vscale x 16 x i8>, i32) #0

; Function Attrs: nounwind
define <vscale x 16 x i32> @intrinsic_vqmaccsu_4x8x4_tu_i32m8(<vscale x 16 x i32> %0, <vscale x 8 x i8> %1, <vscale x 32 x i8> %2, i32 %3) #0 {
entry:
  %LGV1 = load <4 x i32>, ptr @G.2, align 16
  %LGV = load <4 x i32>, ptr @G.1, align 16
  %B = lshr <4 x i32> %LGV, %LGV1
  %a = call <vscale x 16 x i32> @llvm.riscv.sf.vqmaccsu.4x8x4.nxv16i32.nxv8i8.nxv32i8.i32(<vscale x 16 x i32> %0, <vscale x 8 x i8> %1, <vscale x 32 x i8> %2, i32 %3, i32 2)
  %C = icmp sle <vscale x 32 x i8> %2, %2
  store <vscale x 32 x i1> %C, ptr poison, align 4
  store <4 x i32> %B, ptr poison, align 16
  ret <vscale x 16 x i32> %a
}

; Function Attrs: nounwind
declare <vscale x 16 x i32> @intrinsic_vqmaccsu_4x8x4_ta_i32m8(<vscale x 16 x i32>, <vscale x 8 x i8>, <vscale x 32 x i8>, i32) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 16 x i32> @llvm.riscv.sf.vqmaccsu.4x8x4.nxv16i32.nxv8i8.nxv32i8.i32(<vscale x 16 x i32>, <vscale x 8 x i8>, <vscale x 32 x i8>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x i32> @llvm.riscv.sf.vqmaccsu.4x8x4.nxv2i32.nxv8i8.nxv4i8.i32(<vscale x 2 x i32>, <vscale x 8 x i8>, <vscale x 4 x i8>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i32> @llvm.riscv.sf.vqmaccsu.4x8x4.nxv4i32.nxv8i8.nxv8i8.i32(<vscale x 4 x i32>, <vscale x 8 x i8>, <vscale x 8 x i8>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x i32> @llvm.riscv.sf.vqmaccsu.4x8x4.nxv8i32.nxv8i8.nxv16i8.i32(<vscale x 8 x i32>, <vscale x 8 x i8>, <vscale x 16 x i8>, i32, i32 immarg) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(none) }
