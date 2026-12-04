; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32d -mattr=+v,+zvfh -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 -1
@G.1 = global i1 false
@G.2 = global <4 x i32> splat (i32 2147483647)
@G.3 = global <4 x i1> splat (i1 true)

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vfnmsac_vv_nxv1f16_nxv1f16_nxv1f16(<vscale x 1 x half>, <vscale x 1 x half>, <vscale x 1 x half>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vfnmsac_mask_vv_nxv1f16_nxv1f16_nxv1f16(<vscale x 1 x half>, <vscale x 1 x half>, <vscale x 1 x half>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
define <vscale x 2 x half> @intrinsic_vfnmsac_vv_nxv2f16_nxv2f16_nxv2f16(<vscale x 2 x half> %0, <vscale x 2 x half> %1, <vscale x 2 x half> %2, i32 %3) #0 {
entry:
  %a = call <vscale x 2 x half> @llvm.riscv.vfnmsac.nxv2f16.nxv2f16.i32(<vscale x 2 x half> %0, <vscale x 2 x half> %1, <vscale x 2 x half> %2, i32 0, i32 %3, i32 0)
  %C = fcmp ule <vscale x 2 x half> %1, zeroinitializer
  store <vscale x 2 x i1> %C, ptr poison, align 1
  ret <vscale x 2 x half> %a
}

; Function Attrs: nounwind
define <vscale x 2 x half> @intrinsic_vfnmsac_mask_vv_nxv2f16_nxv2f16_nxv2f16(<vscale x 2 x half> %0, <vscale x 2 x half> %1, <vscale x 2 x half> %2, <vscale x 2 x i1> %3, i32 %4) #0 {
entry:
  %LGV = load <4 x i32>, ptr @G.2, align 16
  %C = icmp eq <4 x i32> %LGV, splat (i32 42)
  %a = call <vscale x 2 x half> @llvm.riscv.vfnmsac.mask.nxv2f16.nxv2f16.i32(<vscale x 2 x half> %0, <vscale x 2 x half> %1, <vscale x 2 x half> %2, <vscale x 2 x i1> %3, i32 0, i32 %4, i32 0)
  store <4 x i1> %C, ptr @G.3, align 1
  ret <vscale x 2 x half> %a
}

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vfnmsac_vv_nxv4f16_nxv4f16_nxv4f16(<vscale x 4 x half>, <vscale x 4 x half>, <vscale x 4 x half>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vfnmsac_mask_vv_nxv4f16_nxv4f16_nxv4f16(<vscale x 4 x half>, <vscale x 4 x half>, <vscale x 4 x half>, <vscale x 4 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vfnmsac_vv_nxv8f16_nxv8f16_nxv8f16(<vscale x 8 x half>, <vscale x 8 x half>, <vscale x 8 x half>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vfnmsac_mask_vv_nxv8f16_nxv8f16_nxv8f16(<vscale x 8 x half>, <vscale x 8 x half>, <vscale x 8 x half>, <vscale x 8 x i1>, i32) #0

; Function Attrs: nounwind
define <vscale x 16 x half> @intrinsic_vfnmsac_vv_nxv16f16_nxv16f16_nxv16f16(<vscale x 16 x half> %0, <vscale x 16 x half> %1, <vscale x 16 x half> %2, i32 %3) #0 {
entry:
  %B = fadd <vscale x 16 x half> %0, %0
  ret <vscale x 16 x half> %B
}

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vfnmsac_mask_vv_nxv16f16_nxv16f16_nxv16f16(<vscale x 16 x half>, <vscale x 16 x half>, <vscale x 16 x half>, <vscale x 16 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vfnmsac_vv_nxv1f32_nxv1f32_nxv1f32(<vscale x 1 x float>, <vscale x 1 x float>, <vscale x 1 x float>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vfnmsac_mask_vv_nxv1f32_nxv1f32_nxv1f32(<vscale x 1 x float>, <vscale x 1 x float>, <vscale x 1 x float>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vfnmsac_vv_nxv2f32_nxv2f32_nxv2f32(<vscale x 2 x float>, <vscale x 2 x float>, <vscale x 2 x float>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vfnmsac_mask_vv_nxv2f32_nxv2f32_nxv2f32(<vscale x 2 x float>, <vscale x 2 x float>, <vscale x 2 x float>, <vscale x 2 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vfnmsac_vv_nxv4f32_nxv4f32_nxv4f32(<vscale x 4 x float>, <vscale x 4 x float>, <vscale x 4 x float>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vfnmsac_mask_vv_nxv4f32_nxv4f32_nxv4f32(<vscale x 4 x float>, <vscale x 4 x float>, <vscale x 4 x float>, <vscale x 4 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vfnmsac_vv_nxv8f32_nxv8f32_nxv8f32(<vscale x 8 x float>, <vscale x 8 x float>, <vscale x 8 x float>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vfnmsac_mask_vv_nxv8f32_nxv8f32_nxv8f32(<vscale x 8 x float>, <vscale x 8 x float>, <vscale x 8 x float>, <vscale x 8 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vfnmsac_vv_nxv1f64_nxv1f64_nxv1f64(<vscale x 1 x double>, <vscale x 1 x double>, <vscale x 1 x double>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vfnmsac_mask_vv_nxv1f64_nxv1f64_nxv1f64(<vscale x 1 x double>, <vscale x 1 x double>, <vscale x 1 x double>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vfnmsac_vv_nxv2f64_nxv2f64_nxv2f64(<vscale x 2 x double>, <vscale x 2 x double>, <vscale x 2 x double>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vfnmsac_mask_vv_nxv2f64_nxv2f64_nxv2f64(<vscale x 2 x double>, <vscale x 2 x double>, <vscale x 2 x double>, <vscale x 2 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vfnmsac_vv_nxv4f64_nxv4f64_nxv4f64(<vscale x 4 x double>, <vscale x 4 x double>, <vscale x 4 x double>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vfnmsac_mask_vv_nxv4f64_nxv4f64_nxv4f64(<vscale x 4 x double>, <vscale x 4 x double>, <vscale x 4 x double>, <vscale x 4 x i1>, i32) #0

; Function Attrs: nounwind
define <vscale x 1 x half> @intrinsic_vfnmsac_vf_nxv1f16_f16_nxv1f16(<vscale x 1 x half> %0, half %1, <vscale x 1 x half> %2, i32 %3) #0 {
entry:
  %C = fcmp olt <vscale x 1 x half> %0, %0
  %a = call <vscale x 1 x half> @llvm.riscv.vfnmsac.nxv1f16.f16.i32(<vscale x 1 x half> %0, half %1, <vscale x 1 x half> %2, i32 0, i32 %3, i32 0)
  store <vscale x 1 x i1> %C, ptr poison, align 1
  ret <vscale x 1 x half> %a
}

; Function Attrs: nounwind
declare <vscale x 1 x half> @intrinsic_vfnmsac_mask_vf_nxv1f16_f16_nxv1f16(<vscale x 1 x half>, half, <vscale x 1 x half>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x half> @intrinsic_vfnmsac_vf_nxv2f16_f16_nxv2f16(<vscale x 2 x half>, half, <vscale x 2 x half>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x half> @intrinsic_vfnmsac_mask_vf_nxv2f16_f16_nxv2f16(<vscale x 2 x half>, half, <vscale x 2 x half>, <vscale x 2 x i1>, i32) #0

; Function Attrs: nounwind
define <vscale x 4 x half> @intrinsic_vfnmsac_vf_nxv4f16_f16_nxv4f16(<vscale x 4 x half> %0, half %1, <vscale x 4 x half> %2, i32 %3) #0 {
entry:
  %LGV = load i16, ptr @G, align 2
  %a = call <vscale x 4 x half> @llvm.riscv.vfnmsac.nxv4f16.f16.i32(<vscale x 4 x half> %0, half %1, <vscale x 4 x half> %2, i32 0, i32 %3, i32 0)
  switch i16 %LGV, label %SW_D [
    i16 -30494, label %SW_C
    i16 -1228, label %SW_C1
    i16 4047, label %SW_C2
    i16 15424, label %SW_C3
    i16 28559, label %SW_C4
  ]

BB:                                               ; preds = %SW_C4, %SW_C3, %SW_C1, %SW_C
  ret <vscale x 4 x half> %a

SW_D:                                             ; preds = %entry
  ret <vscale x 4 x half> %0

SW_C:                                             ; preds = %entry
  br label %BB

SW_C1:                                            ; preds = %entry
  %B = xor i16 %LGV, 0
  store i16 %B, ptr poison, align 2
  br label %BB

SW_C2:                                            ; preds = %entry
  ret <vscale x 4 x half> splat (half 4.200000e+01)

SW_C3:                                            ; preds = %SW_C3, %entry
  %LGV5 = load i1, ptr @G.1, align 1
  br i1 %LGV5, label %BB, label %SW_C3

SW_C4:                                            ; preds = %entry
  br label %BB
}

; Function Attrs: nounwind
declare <vscale x 4 x half> @intrinsic_vfnmsac_mask_vf_nxv4f16_f16_nxv4f16(<vscale x 4 x half>, half, <vscale x 4 x half>, <vscale x 4 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vfnmsac_vf_nxv8f16_f16_nxv8f16(<vscale x 8 x half>, half, <vscale x 8 x half>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x half> @intrinsic_vfnmsac_mask_vf_nxv8f16_f16_nxv8f16(<vscale x 8 x half>, half, <vscale x 8 x half>, <vscale x 8 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vfnmsac_vf_nxv16f16_f16_nxv16f16(<vscale x 16 x half>, half, <vscale x 16 x half>, i32) #0

; Function Attrs: nounwind
declare <vscale x 16 x half> @intrinsic_vfnmsac_mask_vf_nxv16f16_f16_nxv16f16(<vscale x 16 x half>, half, <vscale x 16 x half>, <vscale x 16 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vfnmsac_vf_nxv1f32_f32_nxv1f32(<vscale x 1 x float>, float, <vscale x 1 x float>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x float> @intrinsic_vfnmsac_mask_vf_nxv1f32_f32_nxv1f32(<vscale x 1 x float>, float, <vscale x 1 x float>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vfnmsac_vf_nxv2f32_f32_nxv2f32(<vscale x 2 x float>, float, <vscale x 2 x float>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x float> @intrinsic_vfnmsac_mask_vf_nxv2f32_f32_nxv2f32(<vscale x 2 x float>, float, <vscale x 2 x float>, <vscale x 2 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vfnmsac_vf_nxv4f32_f32_nxv4f32(<vscale x 4 x float>, float, <vscale x 4 x float>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x float> @intrinsic_vfnmsac_mask_vf_nxv4f32_f32_nxv4f32(<vscale x 4 x float>, float, <vscale x 4 x float>, <vscale x 4 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vfnmsac_vf_nxv8f32_f32_nxv8f32(<vscale x 8 x float>, float, <vscale x 8 x float>, i32) #0

; Function Attrs: nounwind
declare <vscale x 8 x float> @intrinsic_vfnmsac_mask_vf_nxv8f32_f32_nxv8f32(<vscale x 8 x float>, float, <vscale x 8 x float>, <vscale x 8 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vfnmsac_vf_nxv1f64_f64_nxv1f64(<vscale x 1 x double>, double, <vscale x 1 x double>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x double> @intrinsic_vfnmsac_mask_vf_nxv1f64_f64_nxv1f64(<vscale x 1 x double>, double, <vscale x 1 x double>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vfnmsac_vf_nxv2f64_f64_nxv2f64(<vscale x 2 x double>, double, <vscale x 2 x double>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x double> @intrinsic_vfnmsac_mask_vf_nxv2f64_f64_nxv2f64(<vscale x 2 x double>, double, <vscale x 2 x double>, <vscale x 2 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vfnmsac_vf_nxv4f64_f64_nxv4f64(<vscale x 4 x double>, double, <vscale x 4 x double>, i32) #0

; Function Attrs: nounwind
declare <vscale x 4 x double> @intrinsic_vfnmsac_mask_vf_nxv4f64_f64_nxv4f64(<vscale x 4 x double>, double, <vscale x 4 x double>, <vscale x 4 x i1>, i32) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 16 x half> @llvm.riscv.vfnmsac.mask.nxv16f16.f16.i32(<vscale x 16 x half>, half, <vscale x 16 x half>, <vscale x 16 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 16 x half> @llvm.riscv.vfnmsac.mask.nxv16f16.nxv16f16.i32(<vscale x 16 x half>, <vscale x 16 x half>, <vscale x 16 x half>, <vscale x 16 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x half> @llvm.riscv.vfnmsac.mask.nxv1f16.f16.i32(<vscale x 1 x half>, half, <vscale x 1 x half>, <vscale x 1 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x half> @llvm.riscv.vfnmsac.mask.nxv1f16.nxv1f16.i32(<vscale x 1 x half>, <vscale x 1 x half>, <vscale x 1 x half>, <vscale x 1 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x float> @llvm.riscv.vfnmsac.mask.nxv1f32.f32.i32(<vscale x 1 x float>, float, <vscale x 1 x float>, <vscale x 1 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x float> @llvm.riscv.vfnmsac.mask.nxv1f32.nxv1f32.i32(<vscale x 1 x float>, <vscale x 1 x float>, <vscale x 1 x float>, <vscale x 1 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x double> @llvm.riscv.vfnmsac.mask.nxv1f64.f64.i32(<vscale x 1 x double>, double, <vscale x 1 x double>, <vscale x 1 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x double> @llvm.riscv.vfnmsac.mask.nxv1f64.nxv1f64.i32(<vscale x 1 x double>, <vscale x 1 x double>, <vscale x 1 x double>, <vscale x 1 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x half> @llvm.riscv.vfnmsac.mask.nxv2f16.f16.i32(<vscale x 2 x half>, half, <vscale x 2 x half>, <vscale x 2 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x half> @llvm.riscv.vfnmsac.mask.nxv2f16.nxv2f16.i32(<vscale x 2 x half>, <vscale x 2 x half>, <vscale x 2 x half>, <vscale x 2 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x float> @llvm.riscv.vfnmsac.mask.nxv2f32.f32.i32(<vscale x 2 x float>, float, <vscale x 2 x float>, <vscale x 2 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x float> @llvm.riscv.vfnmsac.mask.nxv2f32.nxv2f32.i32(<vscale x 2 x float>, <vscale x 2 x float>, <vscale x 2 x float>, <vscale x 2 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x double> @llvm.riscv.vfnmsac.mask.nxv2f64.f64.i32(<vscale x 2 x double>, double, <vscale x 2 x double>, <vscale x 2 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x double> @llvm.riscv.vfnmsac.mask.nxv2f64.nxv2f64.i32(<vscale x 2 x double>, <vscale x 2 x double>, <vscale x 2 x double>, <vscale x 2 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x half> @llvm.riscv.vfnmsac.mask.nxv4f16.f16.i32(<vscale x 4 x half>, half, <vscale x 4 x half>, <vscale x 4 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x half> @llvm.riscv.vfnmsac.mask.nxv4f16.nxv4f16.i32(<vscale x 4 x half>, <vscale x 4 x half>, <vscale x 4 x half>, <vscale x 4 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x float> @llvm.riscv.vfnmsac.mask.nxv4f32.f32.i32(<vscale x 4 x float>, float, <vscale x 4 x float>, <vscale x 4 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x float> @llvm.riscv.vfnmsac.mask.nxv4f32.nxv4f32.i32(<vscale x 4 x float>, <vscale x 4 x float>, <vscale x 4 x float>, <vscale x 4 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x double> @llvm.riscv.vfnmsac.mask.nxv4f64.f64.i32(<vscale x 4 x double>, double, <vscale x 4 x double>, <vscale x 4 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x double> @llvm.riscv.vfnmsac.mask.nxv4f64.nxv4f64.i32(<vscale x 4 x double>, <vscale x 4 x double>, <vscale x 4 x double>, <vscale x 4 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x half> @llvm.riscv.vfnmsac.mask.nxv8f16.f16.i32(<vscale x 8 x half>, half, <vscale x 8 x half>, <vscale x 8 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x half> @llvm.riscv.vfnmsac.mask.nxv8f16.nxv8f16.i32(<vscale x 8 x half>, <vscale x 8 x half>, <vscale x 8 x half>, <vscale x 8 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x float> @llvm.riscv.vfnmsac.mask.nxv8f32.f32.i32(<vscale x 8 x float>, float, <vscale x 8 x float>, <vscale x 8 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x float> @llvm.riscv.vfnmsac.mask.nxv8f32.nxv8f32.i32(<vscale x 8 x float>, <vscale x 8 x float>, <vscale x 8 x float>, <vscale x 8 x i1>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 16 x half> @llvm.riscv.vfnmsac.nxv16f16.f16.i32(<vscale x 16 x half>, half, <vscale x 16 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 16 x half> @llvm.riscv.vfnmsac.nxv16f16.nxv16f16.i32(<vscale x 16 x half>, <vscale x 16 x half>, <vscale x 16 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x half> @llvm.riscv.vfnmsac.nxv1f16.f16.i32(<vscale x 1 x half>, half, <vscale x 1 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x half> @llvm.riscv.vfnmsac.nxv1f16.nxv1f16.i32(<vscale x 1 x half>, <vscale x 1 x half>, <vscale x 1 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x float> @llvm.riscv.vfnmsac.nxv1f32.f32.i32(<vscale x 1 x float>, float, <vscale x 1 x float>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x float> @llvm.riscv.vfnmsac.nxv1f32.nxv1f32.i32(<vscale x 1 x float>, <vscale x 1 x float>, <vscale x 1 x float>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x double> @llvm.riscv.vfnmsac.nxv1f64.f64.i32(<vscale x 1 x double>, double, <vscale x 1 x double>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x double> @llvm.riscv.vfnmsac.nxv1f64.nxv1f64.i32(<vscale x 1 x double>, <vscale x 1 x double>, <vscale x 1 x double>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x half> @llvm.riscv.vfnmsac.nxv2f16.f16.i32(<vscale x 2 x half>, half, <vscale x 2 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x half> @llvm.riscv.vfnmsac.nxv2f16.nxv2f16.i32(<vscale x 2 x half>, <vscale x 2 x half>, <vscale x 2 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x float> @llvm.riscv.vfnmsac.nxv2f32.f32.i32(<vscale x 2 x float>, float, <vscale x 2 x float>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x float> @llvm.riscv.vfnmsac.nxv2f32.nxv2f32.i32(<vscale x 2 x float>, <vscale x 2 x float>, <vscale x 2 x float>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x double> @llvm.riscv.vfnmsac.nxv2f64.f64.i32(<vscale x 2 x double>, double, <vscale x 2 x double>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x double> @llvm.riscv.vfnmsac.nxv2f64.nxv2f64.i32(<vscale x 2 x double>, <vscale x 2 x double>, <vscale x 2 x double>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x half> @llvm.riscv.vfnmsac.nxv4f16.f16.i32(<vscale x 4 x half>, half, <vscale x 4 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x half> @llvm.riscv.vfnmsac.nxv4f16.nxv4f16.i32(<vscale x 4 x half>, <vscale x 4 x half>, <vscale x 4 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x float> @llvm.riscv.vfnmsac.nxv4f32.f32.i32(<vscale x 4 x float>, float, <vscale x 4 x float>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x float> @llvm.riscv.vfnmsac.nxv4f32.nxv4f32.i32(<vscale x 4 x float>, <vscale x 4 x float>, <vscale x 4 x float>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x double> @llvm.riscv.vfnmsac.nxv4f64.f64.i32(<vscale x 4 x double>, double, <vscale x 4 x double>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x double> @llvm.riscv.vfnmsac.nxv4f64.nxv4f64.i32(<vscale x 4 x double>, <vscale x 4 x double>, <vscale x 4 x double>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x half> @llvm.riscv.vfnmsac.nxv8f16.f16.i32(<vscale x 8 x half>, half, <vscale x 8 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x half> @llvm.riscv.vfnmsac.nxv8f16.nxv8f16.i32(<vscale x 8 x half>, <vscale x 8 x half>, <vscale x 8 x half>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x float> @llvm.riscv.vfnmsac.nxv8f32.f32.i32(<vscale x 8 x float>, float, <vscale x 8 x float>, i32 immarg, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x float> @llvm.riscv.vfnmsac.nxv8f32.nxv8f32.i32(<vscale x 8 x float>, <vscale x 8 x float>, <vscale x 8 x float>, i32 immarg, i32, i32 immarg) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(none) }
