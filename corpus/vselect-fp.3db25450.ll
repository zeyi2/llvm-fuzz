; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32d -verify-machineinstrs -mattr=+m,+d,+zfh,+zvfh,+v -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global bfloat 4.200000e+01

declare <vscale x 1 x half> @vfmerge_vv_nxv1f16(<vscale x 1 x half>, <vscale x 1 x half>, <vscale x 1 x i1>)

declare <vscale x 1 x half> @vfmerge_fv_nxv1f16(<vscale x 1 x half>, half, <vscale x 1 x i1>)

define <vscale x 2 x half> @vfmerge_vv_nxv2f16(<vscale x 2 x half> %va, <vscale x 2 x half> %vb, <vscale x 2 x i1> %cond) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load bfloat, ptr @G, align 2
  %vc = select <vscale x 2 x i1> %cond, <vscale x 2 x half> %va, <vscale x 2 x half> %vb
  %C = fcmp oeq bfloat 9.183550e-41, %LGV
  store i1 %C, ptr %A, align 1
  ret <vscale x 2 x half> %vc
}

declare <vscale x 2 x half> @vfmerge_fv_nxv2f16(<vscale x 2 x half>, half, <vscale x 2 x i1>)

declare <vscale x 4 x half> @vfmerge_vv_nxv4f16(<vscale x 4 x half>, <vscale x 4 x half>, <vscale x 4 x i1>)

declare <vscale x 4 x half> @vfmerge_fv_nxv4f16(<vscale x 4 x half>, half, <vscale x 4 x i1>)

declare <vscale x 8 x half> @vfmerge_vv_nxv8f16(<vscale x 8 x half>, <vscale x 8 x half>, <vscale x 8 x i1>)

declare <vscale x 8 x half> @vfmerge_fv_nxv8f16(<vscale x 8 x half>, half, <vscale x 8 x i1>)

declare <vscale x 8 x half> @vfmerge_zv_nxv8f16(<vscale x 8 x half>, <vscale x 8 x i1>)

declare <vscale x 8 x half> @vfmerge_nzv_nxv8f16(<vscale x 8 x half>, <vscale x 8 x i1>)

declare <vscale x 8 x half> @vmerge_truelhs_nxv8f16_0(<vscale x 8 x half>, <vscale x 8 x half>)

declare <vscale x 8 x half> @vmerge_falselhs_nxv8f16_0(<vscale x 8 x half>, <vscale x 8 x half>)

declare <vscale x 16 x half> @vfmerge_vv_nxv16f16(<vscale x 16 x half>, <vscale x 16 x half>, <vscale x 16 x i1>)

declare <vscale x 16 x half> @vfmerge_fv_nxv16f16(<vscale x 16 x half>, half, <vscale x 16 x i1>)

declare <vscale x 32 x half> @vfmerge_vv_nxv32f16(<vscale x 32 x half>, <vscale x 32 x half>, <vscale x 32 x i1>)

declare <vscale x 32 x half> @vfmerge_fv_nxv32f16(<vscale x 32 x half>, half, <vscale x 32 x i1>)

declare <vscale x 1 x float> @vfmerge_vv_nxv1f32(<vscale x 1 x float>, <vscale x 1 x float>, <vscale x 1 x i1>)

declare <vscale x 1 x float> @vfmerge_fv_nxv1f32(<vscale x 1 x float>, float, <vscale x 1 x i1>)

declare <vscale x 2 x float> @vfmerge_vv_nxv2f32(<vscale x 2 x float>, <vscale x 2 x float>, <vscale x 2 x i1>)

declare <vscale x 2 x float> @vfmerge_fv_nxv2f32(<vscale x 2 x float>, float, <vscale x 2 x i1>)

declare <vscale x 4 x float> @vfmerge_vv_nxv4f32(<vscale x 4 x float>, <vscale x 4 x float>, <vscale x 4 x i1>)

declare <vscale x 4 x float> @vfmerge_fv_nxv4f32(<vscale x 4 x float>, float, <vscale x 4 x i1>)

declare <vscale x 8 x float> @vfmerge_vv_nxv8f32(<vscale x 8 x float>, <vscale x 8 x float>, <vscale x 8 x i1>)

declare <vscale x 8 x float> @vfmerge_fv_nxv8f32(<vscale x 8 x float>, float, <vscale x 8 x i1>)

declare <vscale x 8 x float> @vfmerge_zv_nxv8f32(<vscale x 8 x float>, <vscale x 8 x i1>)

declare <vscale x 8 x float> @vfmerge_nzv_nxv8f32(<vscale x 8 x float>, <vscale x 8 x i1>)

declare <vscale x 16 x float> @vfmerge_vv_nxv16f32(<vscale x 16 x float>, <vscale x 16 x float>, <vscale x 16 x i1>)

declare <vscale x 16 x float> @vfmerge_fv_nxv16f32(<vscale x 16 x float>, float, <vscale x 16 x i1>)

declare <vscale x 1 x double> @vfmerge_vv_nxv1f64(<vscale x 1 x double>, <vscale x 1 x double>, <vscale x 1 x i1>)

declare <vscale x 1 x double> @vfmerge_fv_nxv1f64(<vscale x 1 x double>, double, <vscale x 1 x i1>)

declare <vscale x 2 x double> @vfmerge_vv_nxv2f64(<vscale x 2 x double>, <vscale x 2 x double>, <vscale x 2 x i1>)

declare <vscale x 2 x double> @vfmerge_fv_nxv2f64(<vscale x 2 x double>, double, <vscale x 2 x i1>)

declare <vscale x 4 x double> @vfmerge_vv_nxv4f64(<vscale x 4 x double>, <vscale x 4 x double>, <vscale x 4 x i1>)

declare <vscale x 4 x double> @vfmerge_fv_nxv4f64(<vscale x 4 x double>, double, <vscale x 4 x i1>)

declare <vscale x 8 x double> @vfmerge_vv_nxv8f64(<vscale x 8 x double>, <vscale x 8 x double>, <vscale x 8 x i1>)

declare <vscale x 8 x double> @vfmerge_fv_nxv8f64(<vscale x 8 x double>, double, <vscale x 8 x i1>)

declare <vscale x 8 x double> @vfmerge_zv_nxv8f64(<vscale x 8 x double>, <vscale x 8 x i1>)

declare <vscale x 8 x double> @vfmerge_nzv_nxv8f64(<vscale x 8 x double>, <vscale x 8 x i1>)

define <vscale x 16 x double> @vselect_combine_regression(<vscale x 16 x i64> %va, <vscale x 16 x double> %vb) {
  %cond = icmp eq <vscale x 16 x i64> %va, zeroinitializer
  %sel = select <vscale x 16 x i1> %cond, <vscale x 16 x double> zeroinitializer, <vscale x 16 x double> %vb
  ret <vscale x 16 x double> %sel
}

declare void @vselect_legalize_regression(<vscale x 16 x double>, <vscale x 16 x i1>, <vscale x 16 x i1>, ptr)

declare <vscale x 2 x double> @vselect_true_hasmultipleuse(<vscale x 2 x i32>, <vscale x 2 x double>)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 2 x double> @llvm.minnum.nxv2f64(<vscale x 2 x double>, <vscale x 2 x double>) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
