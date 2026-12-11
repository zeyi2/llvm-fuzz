; isel-diff-config: -mtriple=riscv64 -mattr=+m,+v -O0 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i8 0
@G.1 = global <8 x i8> splat (i8 -1)

define <vscale x 32 x i32> @callee_scalable_vector_split_indirect(<vscale x 32 x i32> %x, <vscale x 32 x i32> %y) {
  %B = udiv <vscale x 32 x i32> %y, %x
  ret <vscale x 32 x i32> %B
}

define <vscale x 32 x i32> @caller_scalable_vector_split_indirect(<vscale x 32 x i32> %x) {
  %A = alloca <vscale x 32 x i32>, align 128
  store <vscale x 32 x i32> poison, ptr %A, align 128
  %c = alloca i64, align 8
  %L2 = load <vscale x 32 x i32>, ptr %c, align 128
  %L1 = load i16, ptr %c, align 2
  %G = getelementptr ptr, ptr %c, i16 %L1
  %L = load <vscale x 32 x i32>, ptr %c, align 128
  %B = lshr <vscale x 32 x i32> %x, %L
  %a = call <vscale x 32 x i32> @callee_scalable_vector_split_indirect(<vscale x 32 x i32> zeroinitializer, <vscale x 32 x i32> %x)
  %B3 = srem <vscale x 32 x i32> %a, %L2
  store <vscale x 32 x i32> %B, ptr poison, align 128
  store ptr %G, ptr poison, align 8
  store <vscale x 32 x i32> %B3, ptr %A, align 128
  ret <vscale x 32 x i32> %a
}

define target("riscv.vector.tuple", <vscale x 16 x i8>, 2) @caller_tuple_return() {
  %a = call target("riscv.vector.tuple", <vscale x 16 x i8>, 2) @callee_tuple_return()
  %b = call <vscale x 4 x i32> @llvm.riscv.tuple.extract.nxv4i32.triscv.vector.tuple_nxv16i8_2t(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %a, i32 0)
  %c = call <vscale x 4 x i32> @llvm.riscv.tuple.extract.nxv4i32.triscv.vector.tuple_nxv16i8_2t(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %a, i32 1)
  %d = call target("riscv.vector.tuple", <vscale x 16 x i8>, 2) @llvm.riscv.tuple.insert.triscv.vector.tuple_nxv16i8_2t.nxv4i32(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) poison, <vscale x 4 x i32> %c, i32 0)
  %B = lshr <8 x i8> splat (i8 127), splat (i8 -1)
  %e = call target("riscv.vector.tuple", <vscale x 16 x i8>, 2) @llvm.riscv.tuple.insert.triscv.vector.tuple_nxv16i8_2t.nxv4i32(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %d, <vscale x 4 x i32> %b, i32 1)
  store <8 x i8> %B, ptr @G.1, align 8
  ret target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %e
}

declare target("riscv.vector.tuple", <vscale x 16 x i8>, 2) @callee_tuple_return()

define void @caller_tuple_argument(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %x) {
  %C = fcmp ugt double 4.940660e-324, 4.940660e-324
  %LGV = load i8, ptr @G, align 1
  %a = call <vscale x 4 x i32> @llvm.riscv.tuple.extract.nxv4i32.triscv.vector.tuple_nxv16i8_2t(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %x, i32 0)
  store i1 %C, ptr poison, align 1
  switch i8 %LGV, label %SW_D [
    i8 -83, label %SW_C
  ]

BB:                                               ; preds = %SW_C, %SW_D
  %b = call <vscale x 4 x i32> @llvm.riscv.tuple.extract.nxv4i32.triscv.vector.tuple_nxv16i8_2t(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %x, i32 1)
  %c = call target("riscv.vector.tuple", <vscale x 16 x i8>, 2) @llvm.riscv.tuple.insert.triscv.vector.tuple_nxv16i8_2t.nxv4i32(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) poison, <vscale x 4 x i32> %b, i32 0)
  %d = call target("riscv.vector.tuple", <vscale x 16 x i8>, 2) @llvm.riscv.tuple.insert.triscv.vector.tuple_nxv16i8_2t.nxv4i32(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %c, <vscale x 4 x i32> %a, i32 1)
  call void @callee_tuple_argument(target("riscv.vector.tuple", <vscale x 16 x i8>, 2) %d)
  ret void

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB
}

declare void @callee_tuple_argument(target("riscv.vector.tuple", <vscale x 16 x i8>, 2))

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <vscale x 4 x i32> @llvm.riscv.tuple.extract.nxv4i32.triscv.vector.tuple_nxv16i8_2t(target("riscv.vector.tuple", <vscale x 16 x i8>, 2), i32 immarg) #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare target("riscv.vector.tuple", <vscale x 16 x i8>, 2) @llvm.riscv.tuple.insert.triscv.vector.tuple_nxv16i8_2t.nxv4i32(target("riscv.vector.tuple", <vscale x 16 x i8>, 2), <vscale x 4 x i32>, i32 immarg) #0

attributes #0 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
