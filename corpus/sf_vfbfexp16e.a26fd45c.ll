; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+v,+zvfbfmin,+xsfvfbfexp16e,+zve64d,+zvbb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global i1 false

; Function Attrs: nounwind
declare <vscale x 1 x bfloat> @intrinsic_sf_vfexp_v_nxv1bf16(<vscale x 1 x bfloat>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x bfloat> @intrinsic_sf_vfexp_v_nxv2bf16(<vscale x 2 x bfloat>, i32) #0

; Function Attrs: nounwind
define <vscale x 4 x bfloat> @intrinsic_sf_vfexp_v_nxv4bf16(<vscale x 4 x bfloat> %0, i32 %1) #0 {
entry:
  %a = call <vscale x 4 x bfloat> @llvm.riscv.sf.vfexp.nxv4bf16.i32(<vscale x 4 x bfloat> poison, <vscale x 4 x bfloat> %0, i32 %1)
  %C = fcmp ueq double +inf, +inf
  store i1 %C, ptr @G, align 1
  ret <vscale x 4 x bfloat> %a
}

; Function Attrs: nounwind
define <vscale x 8 x bfloat> @intrinsic_sf_vfexp_v_nxv8bf16(<vscale x 8 x bfloat> %0, i32 %1) #0 {
entry:
  %A = alloca <vscale x 8 x i1>, align 1
  store <vscale x 8 x i1> poison, ptr %A, align 1
  %a = call <vscale x 8 x bfloat> @llvm.riscv.sf.vfexp.nxv8bf16.i32(<vscale x 8 x bfloat> poison, <vscale x 8 x bfloat> %0, i32 %1)
  %C = fcmp ule <vscale x 8 x bfloat> %a, splat (bfloat +qnan)
  store <vscale x 8 x i1> %C, ptr %A, align 1
  ret <vscale x 8 x bfloat> %a
}

; Function Attrs: nounwind
declare <vscale x 16 x bfloat> @intrinsic_sf_vfexp_v_nxv16bf16(<vscale x 16 x bfloat>, i32) #0

; Function Attrs: nounwind
declare <vscale x 32 x bfloat> @intrinsic_sf_vfexp_v_nxv32bf16(<vscale x 32 x bfloat>, i32) #0

; Function Attrs: nounwind
declare <vscale x 1 x bfloat> @intrinsic_sf_vfexp_mask_v_nxv1bf16(<vscale x 1 x bfloat>, <vscale x 1 x bfloat>, <vscale x 1 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 2 x bfloat> @intrinsic_sf_vfexp_mask_v_nxv2bf16(<vscale x 2 x bfloat>, <vscale x 2 x bfloat>, <vscale x 2 x i1>, i32) #0

; Function Attrs: nounwind
define <vscale x 4 x bfloat> @intrinsic_sf_vfexp_mask_v_nxv4bf16(<vscale x 4 x bfloat> %0, <vscale x 4 x bfloat> %1, <vscale x 4 x i1> %m, i32 %2) #0 {
entry:
  %A10 = alloca i1, align 1
  store i1 true, ptr %A10, align 1
  %A7 = alloca i1, align 1
  store i1 true, ptr %A7, align 1
  %A = alloca i16, align 2
  store i16 0, ptr %A, align 2
  %a = call <vscale x 4 x bfloat> @llvm.riscv.sf.vfexp.mask.nxv4bf16.i32(<vscale x 4 x bfloat> %0, <vscale x 4 x bfloat> %1, <vscale x 4 x i1> %m, i32 %2, i32 0)
  %L = load i16, ptr %A, align 2
  switch i16 %L, label %SW_D [
    i16 -1314, label %SW_C
    i16 -5541, label %SW_C1
    i16 7684, label %SW_C2
    i16 -22147, label %SW_C3
    i16 -7909, label %SW_C4
    i16 -1410, label %SW_C5
    i16 696, label %SW_C6
  ]

BB:                                               ; preds = %SW_C6, %SW_C4, %SW_C3, %SW_C2, %SW_C1, %SW_C
  ret <vscale x 4 x bfloat> %a

SW_D:                                             ; preds = %entry
  ret <vscale x 4 x bfloat> splat (bfloat 1.000000e+00)

SW_C:                                             ; preds = %entry
  br label %BB

SW_C1:                                            ; preds = %entry
  br label %BB

SW_C2:                                            ; preds = %entry
  br label %BB

SW_C3:                                            ; preds = %SW_C3, %entry
  %LGV = load i1, ptr @G.1, align 1
  br i1 %LGV, label %SW_C3, label %BB

SW_C4:                                            ; preds = %SW_C4, %entry
  %L8 = load i1, ptr %A7, align 1
  br i1 %L8, label %BB, label %SW_C4

SW_C5:                                            ; preds = %entry
  ret <vscale x 4 x bfloat> %0

SW_C6:                                            ; preds = %SW_C6, %entry
  %LGV9 = load i1, ptr @G.1, align 1
  %L11 = load i1, ptr %A10, align 1
  br i1 %L11, label %SW_C6, label %BB
}

; Function Attrs: nounwind
declare <vscale x 8 x bfloat> @intrinsic_sf_vfexp_mask_v_nxv8bf16(<vscale x 8 x bfloat>, <vscale x 8 x bfloat>, <vscale x 8 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 16 x bfloat> @intrinsic_sf_vfexp_mask_v_nxv16bf16(<vscale x 16 x bfloat>, <vscale x 16 x bfloat>, <vscale x 16 x i1>, i32) #0

; Function Attrs: nounwind
declare <vscale x 32 x bfloat> @intrinsic_sf_vfexp_mask_v_nxv32bf16(<vscale x 32 x bfloat>, <vscale x 32 x bfloat>, <vscale x 32 x i1>, i32) #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 16 x bfloat> @llvm.riscv.sf.vfexp.mask.nxv16bf16.i32(<vscale x 16 x bfloat>, <vscale x 16 x bfloat>, <vscale x 16 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x bfloat> @llvm.riscv.sf.vfexp.mask.nxv1bf16.i32(<vscale x 1 x bfloat>, <vscale x 1 x bfloat>, <vscale x 1 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x bfloat> @llvm.riscv.sf.vfexp.mask.nxv2bf16.i32(<vscale x 2 x bfloat>, <vscale x 2 x bfloat>, <vscale x 2 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 32 x bfloat> @llvm.riscv.sf.vfexp.mask.nxv32bf16.i32(<vscale x 32 x bfloat>, <vscale x 32 x bfloat>, <vscale x 32 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x bfloat> @llvm.riscv.sf.vfexp.mask.nxv4bf16.i32(<vscale x 4 x bfloat>, <vscale x 4 x bfloat>, <vscale x 4 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x bfloat> @llvm.riscv.sf.vfexp.mask.nxv8bf16.i32(<vscale x 8 x bfloat>, <vscale x 8 x bfloat>, <vscale x 8 x i1>, i32, i32 immarg) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 16 x bfloat> @llvm.riscv.sf.vfexp.nxv16bf16.i32(<vscale x 16 x bfloat>, <vscale x 16 x bfloat>, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 1 x bfloat> @llvm.riscv.sf.vfexp.nxv1bf16.i32(<vscale x 1 x bfloat>, <vscale x 1 x bfloat>, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 2 x bfloat> @llvm.riscv.sf.vfexp.nxv2bf16.i32(<vscale x 2 x bfloat>, <vscale x 2 x bfloat>, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 32 x bfloat> @llvm.riscv.sf.vfexp.nxv32bf16.i32(<vscale x 32 x bfloat>, <vscale x 32 x bfloat>, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 4 x bfloat> @llvm.riscv.sf.vfexp.nxv4bf16.i32(<vscale x 4 x bfloat>, <vscale x 4 x bfloat>, i32) #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare <vscale x 8 x bfloat> @llvm.riscv.sf.vfexp.nxv8bf16.i32(<vscale x 8 x bfloat>, <vscale x 8 x bfloat>, i32) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(none) }
