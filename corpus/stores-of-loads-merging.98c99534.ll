; isel-diff-config: -mtriple=riscv64 -mattr=+v,+b,+zvfh -O0 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <2 x i64> zeroinitializer
@G.1 = global i32 0
@G.2 = global ptr poison
@G.3 = global i32 0
@G.4 = global i32 1

declare void @g()

declare void @f(ptr, ptr, ptr, ptr, ptr, ptr, double)

declare void @f1(ptr, ptr, double)

define void @i8_i16(ptr %p, ptr %q) {
  %LGV = load i32, ptr @G.3, align 4
  %p0 = getelementptr i8, ptr %p, i64 0
  %L = load i32, ptr %p0, align 4
  %p1 = getelementptr i8, ptr %p, i64 1
  %x0 = load i8, ptr %p0, align 2
  %x1 = load i8, ptr %p1, align 1
  call void @g()
  %B = lshr i32 %LGV, %L
  %q0 = getelementptr i8, ptr %q, i64 0
  %q1 = getelementptr i8, ptr %q, i64 1
  store i8 %x0, ptr %q0, align 2
  store i8 %x1, ptr %q1, align 1
  store i32 %B, ptr @G.4, align 4
  ret void
}

declare void @i8_i16_rotate(ptr, ptr)

declare void @i8_i16_resched_readnone_ld(ptr, ptr)

define void @i8_i16_resched_readnone_st(ptr %p, ptr %q) {
  %LGV1 = load i32, ptr @G.1, align 4
  %p0 = getelementptr i8, ptr %p, i64 0
  %p1 = getelementptr i8, ptr %p, i64 1
  %x0 = load i8, ptr %p0, align 2
  %x1 = load i8, ptr %p1, align 1
  call void @g()
  %q0 = getelementptr i8, ptr %q, i64 0
  %G = getelementptr <2 x i64>, ptr %q0, i32 %LGV1
  store i8 %x0, ptr %q0, align 2
  call void @g() #1
  %q1 = getelementptr i8, ptr %q, i64 1
  store i8 %x1, ptr %q1, align 1
  store ptr %G, ptr @G.2, align 8
  ret void
}

declare void @i32_i64(ptr, ptr)

declare void @i32_i64_rotate(ptr, ptr)

declare void @v2i8_v4i8(ptr, ptr)

declare void @v16i8_v32i8(ptr, ptr)

declare void @two_half(ptr, ptr)

define void @two_half_unaligned(ptr %p, ptr %q) {
  %p0 = getelementptr i8, ptr %p, i64 0
  %L1 = load i1, ptr %p0, align 1
  %p1 = getelementptr i8, ptr %p, i64 2
  %x0 = load half, ptr %p0, align 2
  %x1 = load half, ptr %p1, align 2
  call void @g()
  %q0 = getelementptr i8, ptr %q, i64 0
  %G = getelementptr i8, ptr %p, i1 %L1
  %q1 = getelementptr i8, ptr %q, i64 2
  store half %x0, ptr %q0, align 2
  store half %x1, ptr %q1, align 2
  store ptr %G, ptr %q1, align 8
  ret void
}

declare void @two_float(ptr, ptr)

declare void @two_float_unaligned(ptr, ptr)

declare void @two_float_rotate(ptr, ptr)

define void @two_double(ptr %p, ptr %q) {
  %p0 = getelementptr i8, ptr %p, i64 0
  %L = load i128, ptr %p0, align 4
  %p1 = getelementptr i8, ptr %p, i64 8
  %x0 = load double, ptr %p0, align 8
  %x1 = load double, ptr %p1, align 8
  call void @g()
  %G = getelementptr ptr, ptr %q, i128 %L
  %q0 = getelementptr i8, ptr %q, i64 0
  %q1 = getelementptr i8, ptr %q, i64 8
  store double %x0, ptr %q0, align 8
  store double %x1, ptr %q1, align 8
  store ptr %G, ptr %q1, align 8
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind strictfp willreturn memory(inaccessiblemem: readwrite)
declare i32 @llvm.experimental.constrained.fptoui.i32.f64(double, metadata) #0

attributes #0 = { nocallback nofree nosync nounwind strictfp willreturn memory(inaccessiblemem: readwrite) }
attributes #1 = { memory(none) }
