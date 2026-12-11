; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+zvfbfwma -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global <32 x i1> zeroinitializer

declare <1 x float> @vfwmaccbf16_vv_v1f32(<1 x float>, <1 x bfloat>, <1 x bfloat>)

declare <1 x float> @vfwmaccbf16_vf_v1f32(<1 x float>, bfloat, <1 x bfloat>)

declare <2 x float> @vfwmaccbf16_vv_v2f32(<2 x float>, <2 x bfloat>, <2 x bfloat>)

declare <2 x float> @vfwmaccbf16_vf_v2f32(<2 x float>, bfloat, <2 x bfloat>)

declare <4 x float> @vfwmaccbf16_vv_v4f32(<4 x float>, <4 x bfloat>, <4 x bfloat>)

declare <4 x float> @vfwmaccbf16_vf_v4f32(<4 x float>, bfloat, <4 x bfloat>)

declare <8 x float> @vfwmaccbf16_vv_v8f32(<8 x float>, <8 x bfloat>, <8 x bfloat>)

define <8 x float> @vfwmaccbf16_vf_v8f32(<8 x float> %a, bfloat %b, <8 x bfloat> %c) {
  %b.head = insertelement <8 x bfloat> poison, bfloat %b, i32 0
  %b.splat = shufflevector <8 x bfloat> %b.head, <8 x bfloat> poison, <8 x i32> zeroinitializer
  %C = fcmp ord bfloat %b, %b
  %b.ext = fpext <8 x bfloat> %b.splat to <8 x float>
  %c.ext = fpext <8 x bfloat> %c to <8 x float>
  %res = call <8 x float> @llvm.fma.v8f32(<8 x float> %b.ext, <8 x float> %c.ext, <8 x float> %a)
  store i1 %C, ptr @G, align 1
  ret <8 x float> %res
}

declare <16 x float> @vfwmaccbf16_vv_v16f32(<16 x float>, <16 x bfloat>, <16 x bfloat>)

declare <16 x float> @vfwmaccbf16_vf_v16f32(<16 x float>, bfloat, <16 x bfloat>)

declare <32 x float> @vfwmaccbf32_vv_v32f32(<32 x float>, <32 x bfloat>, <32 x bfloat>)

define <32 x float> @vfwmaccbf32_vf_v32f32(<32 x float> %a, bfloat %b, <32 x bfloat> %c) {
  %b.head = insertelement <32 x bfloat> poison, bfloat %b, i32 0
  %b.splat = shufflevector <32 x bfloat> %b.head, <32 x bfloat> poison, <32 x i32> zeroinitializer
  %C = fcmp ule <32 x bfloat> %b.splat, %b.splat
  %b.ext = fpext <32 x bfloat> %b.splat to <32 x float>
  %c.ext = fpext <32 x bfloat> %c to <32 x float>
  %res = call <32 x float> @llvm.fma.v32f32(<32 x float> %b.ext, <32 x float> %c.ext, <32 x float> %a)
  store <32 x i1> %C, ptr @G.1, align 4
  ret <32 x float> %res
}

declare <4 x float> @vfwmaccbf16_vf_v4f32_scalar_extend(<4 x float>, bfloat, <4 x bfloat>) local_unnamed_addr

declare <4 x float> @mix(<4 x float>, <4 x half>, <4 x bfloat>)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.fma.v16f32(<16 x float>, <16 x float>, <16 x float>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <1 x float> @llvm.fma.v1f32(<1 x float>, <1 x float>, <1 x float>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x float> @llvm.fma.v2f32(<2 x float>, <2 x float>, <2 x float>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <32 x float> @llvm.fma.v32f32(<32 x float>, <32 x float>, <32 x float>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.fma.v4f32(<4 x float>, <4 x float>, <4 x float>) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fma.v8f32(<8 x float>, <8 x float>, <8 x float>) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
