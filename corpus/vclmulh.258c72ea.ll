; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+zvbc,+zhinx -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i8> splat (i8 -1)
@G.1 = global i1 false
@G.2 = global <2 x i64> splat (i64 -9223372036854775808)

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_vv_nxv1i64_nxv1i64(<vscale x 1 x i64>, <vscale x 1 x i64>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_mask_vv_nxv1i64_nxv1i64(<vscale x 1 x i64>, <vscale x 1 x i64>, <vscale x 1 x i64>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vclmulh_vv_nxv2i64_nxv2i64(<vscale x 2 x i64>, <vscale x 2 x i64>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vclmulh_mask_vv_nxv2i64_nxv2i64(<vscale x 2 x i64>, <vscale x 2 x i64>, <vscale x 2 x i64>, <vscale x 2 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vclmulh_vv_nxv4i64_nxv4i64(<vscale x 4 x i64>, <vscale x 4 x i64>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vclmulh_mask_vv_nxv4i64_nxv4i64(<vscale x 4 x i64>, <vscale x 4 x i64>, <vscale x 4 x i64>, <vscale x 4 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x i64> @intrinsic_vclmulh_vv_nxv8i64_nxv8i64(<vscale x 8 x i64>, <vscale x 8 x i64>, i32) #0

; Function Attrs: nounwind
define <vscale x 8 x i64> @intrinsic_vclmulh_mask_vv_nxv8i64_nxv8i64(<vscale x 8 x i64> %0, <vscale x 8 x i64> %1, <vscale x 8 x i64> %2, <vscale x 8 x i1> %3, i32 %4) #0 {
entry:
  %LGV = load <2 x i64>, ptr @G.2, align 16
  %C = icmp uge <2 x i64> splat (i64 42), %LGV
  %a = call <vscale x 8 x i64> @llvm.riscv.vclmulh.mask.nxv8i64.nxv8i64.i32(<vscale x 8 x i64> %0, <vscale x 8 x i64> %1, <vscale x 8 x i64> %2, <vscale x 8 x i1> %3, i32 %4, i32 1)
  store <2 x i1> %C, ptr poison, align 1
  ret <vscale x 8 x i64> %a
}

; Function Attrs: nounwind
define <vscale x 1 x i64> @intrinsic_vclmulh_vx_nxv1i64_i64(<vscale x 1 x i64> %0, i64 %1, i32 %2) #0 {
entry:
  %B = udiv <8 x i8> zeroinitializer, splat (i8 -128)
  %a = call <vscale x 1 x i64> @llvm.riscv.vclmulh.nxv1i64.i64.i32(<vscale x 1 x i64> poison, <vscale x 1 x i64> %0, i64 %1, i32 %2)
  store <8 x i8> %B, ptr @G, align 8
  ret <vscale x 1 x i64> %a
}

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_mask_vx_nxv1i64_i64(<vscale x 1 x i64>, <vscale x 1 x i64>, i64, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vclmulh_vx_nxv2i64_i64(<vscale x 2 x i64>, i64, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x i64> @intrinsic_vclmulh_mask_vx_nxv2i64_i64(<vscale x 2 x i64>, <vscale x 2 x i64>, i64, <vscale x 2 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vclmulh_vx_nxv4i64_i64(<vscale x 4 x i64>, i64, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x i64> @intrinsic_vclmulh_mask_vx_nxv4i64_i64(<vscale x 4 x i64>, <vscale x 4 x i64>, i64, <vscale x 4 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x i64> @intrinsic_vclmulh_vx_nxv8i64_i64(<vscale x 8 x i64>, i64, i32) #0

; Function Attrs: nounwind
define <vscale x 8 x i64> @intrinsic_vclmulh_mask_vx_nxv8i64_i64(<vscale x 8 x i64> %0, <vscale x 8 x i64> %1, i64 %2, <vscale x 8 x i1> %3, i32 %4) #0 {
entry:
  %a = call <vscale x 8 x i64> @llvm.riscv.vclmulh.mask.nxv8i64.i64.i32(<vscale x 8 x i64> %0, <vscale x 8 x i64> %1, i64 %2, <vscale x 8 x i1> %3, i32 %4, i32 1)
  %B1 = ashr <vscale x 8 x i64> %a, %a
  %B = sdiv <vscale x 8 x i1> %3, %3
  store <vscale x 8 x i1> %B, ptr poison, align 1
  store <vscale x 8 x i64> %B1, ptr poison, align 64
  ret <vscale x 8 x i64> %a
}

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_vx_sext_i32(<vscale x 1 x i64>, i32, i32) #0

; Function Attrs: nounwind
define <vscale x 1 x i64> @intrinsic_vclmulh_vx_zext_i32(<vscale x 1 x i64> %0, i32 %1, i32 %2) #0 {
entry:
  %LGV = load i1, ptr @G.1, align 1
  %s = zext i32 %1 to i64
  %a = call <vscale x 1 x i64> @llvm.riscv.vclmulh.nxv1i64.i64.i32(<vscale x 1 x i64> poison, <vscale x 1 x i64> %0, i64 %s, i32 %2)
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  ret <vscale x 1 x i64> %a

T:                                                ; preds = %entry
  br label %BB

F:                                                ; preds = %entry
  br label %BB
}

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_vx_negative_constant(<vscale x 1 x i64>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_vx_positive_constant(<vscale x 1 x i64>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_mask_vx_sext_i32(<vscale x 1 x i64>, <vscale x 1 x i64>, i32, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_mask_vx_zext_i32(<vscale x 1 x i64>, <vscale x 1 x i64>, i32, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_mask_vx_negative_constant(<vscale x 1 x i64>, <vscale x 1 x i64>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x i64> @intrinsic_vclmulh_mask_vx_positive_constant(<vscale x 1 x i64>, <vscale x 1 x i64>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x i64> @llvm.riscv.vclmulh.mask.nxv1i64.i64.i32(<vscale x 1 x i64>, <vscale x 1 x i64>, i64, <vscale x 1 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x i64> @llvm.riscv.vclmulh.mask.nxv1i64.nxv1i64.i32(<vscale x 1 x i64>, <vscale x 1 x i64>, <vscale x 1 x i64>, <vscale x 1 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x i64> @llvm.riscv.vclmulh.mask.nxv2i64.i64.i32(<vscale x 2 x i64>, <vscale x 2 x i64>, i64, <vscale x 2 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x i64> @llvm.riscv.vclmulh.mask.nxv2i64.nxv2i64.i32(<vscale x 2 x i64>, <vscale x 2 x i64>, <vscale x 2 x i64>, <vscale x 2 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.riscv.vclmulh.mask.nxv4i64.i64.i32(<vscale x 4 x i64>, <vscale x 4 x i64>, i64, <vscale x 4 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.riscv.vclmulh.mask.nxv4i64.nxv4i64.i32(<vscale x 4 x i64>, <vscale x 4 x i64>, <vscale x 4 x i64>, <vscale x 4 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x i64> @llvm.riscv.vclmulh.mask.nxv8i64.i64.i32(<vscale x 8 x i64>, <vscale x 8 x i64>, i64, <vscale x 8 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x i64> @llvm.riscv.vclmulh.mask.nxv8i64.nxv8i64.i32(<vscale x 8 x i64>, <vscale x 8 x i64>, <vscale x 8 x i64>, <vscale x 8 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x i64> @llvm.riscv.vclmulh.nxv1i64.i64.i32(<vscale x 1 x i64>, <vscale x 1 x i64>, i64, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x i64> @llvm.riscv.vclmulh.nxv1i64.nxv1i64.i32(<vscale x 1 x i64>, <vscale x 1 x i64>, <vscale x 1 x i64>, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x i64> @llvm.riscv.vclmulh.nxv2i64.i64.i32(<vscale x 2 x i64>, <vscale x 2 x i64>, i64, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x i64> @llvm.riscv.vclmulh.nxv2i64.nxv2i64.i32(<vscale x 2 x i64>, <vscale x 2 x i64>, <vscale x 2 x i64>, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.riscv.vclmulh.nxv4i64.i64.i32(<vscale x 4 x i64>, <vscale x 4 x i64>, i64, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x i64> @llvm.riscv.vclmulh.nxv4i64.nxv4i64.i32(<vscale x 4 x i64>, <vscale x 4 x i64>, <vscale x 4 x i64>, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x i64> @llvm.riscv.vclmulh.nxv8i64.i64.i32(<vscale x 8 x i64>, <vscale x 8 x i64>, i64, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x i64> @llvm.riscv.vclmulh.nxv8i64.nxv8i64.i32(<vscale x 8 x i64>, <vscale x 8 x i64>, <vscale x 8 x i64>, i32) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(none) }
