; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+b,+zvfh -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <2 x i64> zeroinitializer
@G.1 = global i32 0
@G.2 = global ptr poison
@G.3 = global i32 0
@G.4 = global i32 1
@G.5 = global i128 0
@G.6 = global i1 true
@G.7 = global i1 true
@G.8 = global i16 1

declare void @g()

declare void @f(ptr, ptr, ptr, ptr, ptr, ptr, double)

declare void @f1(ptr, ptr, double)

define void @i8_i16(ptr %p, ptr %q) {
  %LGV1 = load i128, ptr @G.5, align 4
  %C = icmp uge i128 0, %LGV1
  %LGV = load i32, ptr @G.3, align 4
  %C2 = icmp eq i1 %C, %C
  %q1 = getelementptr i8, ptr %q, i64 1
  %p0 = getelementptr i8, ptr %p, i64 0
  %L = load i32, ptr %p0, align 4
  %x0 = load i8, ptr %p0, align 2
  %B = lshr i32 %LGV, %L
  %q0 = getelementptr i8, ptr %q, i64 0
  store i32 %B, ptr @G.4, align 4
  store i8 %x0, ptr %q0, align 2
  call void @g()
  %p1 = getelementptr i8, ptr %p, i64 1
  %x1 = load i8, ptr %p1, align 1
  store i8 %x1, ptr %q1, align 1
  store i1 %C, ptr @G.6, align 1
  %C3 = icmp sgt i32 %B, %LGV
  store i1 %C2, ptr @G.7, align 1
  store i1 %C3, ptr @G.7, align 1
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
  %G3 = getelementptr i8, ptr %p, i8 0
  store i8 %x1, ptr %q1, align 1
  store ptr %G, ptr @G.2, align 8
  store ptr %G3, ptr poison, align 8
  ret void
}

declare void @i32_i64(ptr, ptr)

declare void @i32_i64_rotate(ptr, ptr)

declare void @v2i8_v4i8(ptr, ptr)

declare void @v16i8_v32i8(ptr, ptr)

declare void @two_half(ptr, ptr)

define void @two_half_unaligned(ptr %p, ptr %q) {
  %LGV = load i16, ptr @G.8, align 2
  %p0 = getelementptr i8, ptr %p, i64 0
  %L = load i16, ptr %p0, align 2
  %L1 = load i1, ptr %p0, align 1
  %C = icmp sgt i16 %L, %LGV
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
  store i1 %C, ptr @G.6, align 1
  ret void
}

declare void @two_float(ptr, ptr)

declare void @two_float_unaligned(ptr, ptr)

declare void @two_float_rotate(ptr, ptr)

declare void @two_double(ptr, ptr)

; Function Attrs: nocallback nofree nosync nounwind strictfp willreturn memory(inaccessiblemem: readwrite)
declare i32 @llvm.experimental.constrained.fptoui.i32.f64(double, metadata) #0

attributes #0 = { nocallback nofree nosync nounwind strictfp willreturn memory(inaccessiblemem: readwrite) }
attributes #1 = { memory(none) }
