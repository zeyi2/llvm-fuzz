; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 32767
@G.2 = global i8 16
@G.3 = global <2 x i64> splat (i64 42)
@G.4 = global i128 -170141183460469231731687303715884105728

; Function Attrs: nounwind
declare i4 @clmulr_i4(i4, i4) #0

; Function Attrs: nounwind
declare i4 @clmulr_i4_bitreverse(i4, i4) #0

; Function Attrs: nounwind
define i8 @clmulr_i8(i8 %a, i8 %b) #0 {
  %A = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A, align 16
  %LGV = load <2 x i64>, ptr @G.3, align 16
  %a.ext = zext i8 %a to i16
  %b.ext = zext i8 %b to i16
  %clmul = call i16 @llvm.clmul.i16(i16 %a.ext, i16 %b.ext)
  %res.ext = lshr i16 %clmul, 7
  %B1 = xor <2 x i64> splat (i64 -9223372036854775808), %LGV
  %B = mul i16 %clmul, -1
  %res = trunc i16 %res.ext to i8
  store i16 %B, ptr @G, align 2
  store <2 x i64> %B1, ptr %A, align 16
  ret i8 %res
}

; Function Attrs: nounwind
declare i16 @clmulr_i16(i16, i16) #0

; Function Attrs: nounwind
define i32 @clmulr_i32(i32 %a, i32 %b) #0 {
  %LGV = load i128, ptr @G.4, align 4
  %a.ext = zext i32 %a to i64
  %b.ext = zext i32 %b to i64
  %clmul = call i64 @llvm.clmul.i64(i64 %a.ext, i64 %b.ext)
  %res.ext = lshr i64 %clmul, 31
  %res = trunc i64 %res.ext to i32
  switch i128 %LGV, label %SW_D [
    i128 3580684237246770753, label %SW_C
  ]

BB:                                               ; preds = %SW_C, %SW_D
  ret i32 %res

SW_D:                                             ; preds = %0
  br label %BB

SW_C:                                             ; preds = %0
  br label %BB
}

declare i8 @use(i8, i1)

; Function Attrs: nounwind
declare void @commutative_clmulr_i8(i8, i8, ptr, ptr) #0

; Function Attrs: nounwind
declare void @mul_use_commutative_clmul_i8(i8, i8, ptr, ptr) #0

; Function Attrs: nounwind
define void @commutative_clmulr_v2i64(<2 x i64> %x, <2 x i64> %y, ptr %p0, ptr %p1) #0 {
  %x.ext = zext <2 x i64> %x to <2 x i128>
  %LGV = load i8, ptr @G.2, align 1
  %S = shufflevector <2 x i64> %x, <2 x i64> splat (i64 1), <2 x i32> poison
  store <2 x i64> %S, ptr %p0, align 16
  %B1 = srem <2 x i128> %x.ext, splat (i128 1)
  %B = or i8 16, %LGV
  %clmul_yx_lshr = lshr <2 x i128> %B1, splat (i128 63)
  store i8 %B, ptr poison, align 1
  %clmulh_yx = trunc <2 x i128> %clmul_yx_lshr to <2 x i64>
  store <2 x i64> %clmulh_yx, ptr %p1, align 16
  ret void
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i4 @llvm.bitreverse.i4(i4) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.clmul.i16(i16, i16) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.clmul.i32(i32, i32) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i4 @llvm.clmul.i4(i4, i4) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.clmul.i64(i64, i64) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i8 @llvm.clmul.i8(i8, i8) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x i128> @llvm.clmul.v2i128(<2 x i128>, <2 x i128>) #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
