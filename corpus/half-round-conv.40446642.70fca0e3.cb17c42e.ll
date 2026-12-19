; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfhmin,+zbkb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i64 -9223372036854775808
@G.1 = global i64 42
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global bfloat 9.183550e-41
@G.5 = global i16 256
@G.6 = global half 5.960460e-08
@G.7 = global <4 x i32> splat (i32 -2147483648)

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

declare zeroext i16 @test_floor_ui16(half)

declare signext i32 @test_floor_ui32(half)

declare i64 @test_floor_ui64(half)

declare signext i8 @test_ceil_si8(half)

declare signext i16 @test_ceil_si16(half)

declare signext i32 @test_ceil_si32(half)

declare i64 @test_ceil_si64(half)

declare zeroext i8 @test_ceil_ui8(half)

declare zeroext i16 @test_ceil_ui16(half)

declare signext i32 @test_ceil_ui32(half)

declare i64 @test_ceil_ui64(half)

declare signext i8 @test_trunc_si8(half)

declare signext i16 @test_trunc_si16(half)

declare signext i32 @test_trunc_si32(half)

define i64 @test_trunc_si64(half %x) {
  %B = shl <4 x i32> splat (i32 65536), splat (i32 2147483647)
  %LGV1 = load bfloat, ptr @G.4, align 2
  %C = fcmp ule bfloat 1.000000e+00, %LGV1
  %LGV = load i1, ptr @G.3, align 1
  %a = call half @llvm.trunc.f16(half %x)
  %b = fptosi half %a to i64
  store <4 x i32> %B, ptr @G.7, align 16
  br i1 %C, label %T, label %F

BB:                                               ; preds = %F, %T
  ret i64 %b

T:                                                ; preds = %T, %0
  br i1 %LGV, label %BB, label %T

F:                                                ; preds = %0
  br label %BB
}

declare zeroext i8 @test_trunc_ui8(half)

define zeroext i16 @test_trunc_ui16(half %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV1 = load half, ptr @G.6, align 2
  %C2 = fcmp ule half %x, %LGV1
  %a = call half @llvm.trunc.f16(half %x)
  %b = fptoui half %a to i16
  %C = fcmp ugt half %x, %a
  store i1 %C, ptr @G.2, align 1
  store i16 %b, ptr @G.5, align 2
  store i1 %C2, ptr %A, align 1
  ret i16 %b
}

declare signext i32 @test_trunc_ui32(half)

declare i64 @test_trunc_ui64(half)

declare signext i8 @test_round_si8(half)

declare signext i16 @test_round_si16(half)

declare signext i32 @test_round_si32(half)

declare i64 @test_round_si64(half)

declare zeroext i8 @test_round_ui8(half)

declare zeroext i16 @test_round_ui16(half)

declare signext i32 @test_round_ui32(half)

declare i64 @test_round_ui64(half)

declare signext i8 @test_roundeven_si8(half)

declare signext i16 @test_roundeven_si16(half)

declare signext i32 @test_roundeven_si32(half)

declare i64 @test_roundeven_si64(half)

declare zeroext i8 @test_roundeven_ui8(half)

declare zeroext i16 @test_roundeven_ui16(half)

declare signext i32 @test_roundeven_ui32(half)

declare i64 @test_roundeven_ui64(half)

declare half @test_floor_half(half)

declare half @test_ceil_half(half)

declare half @test_trunc_half(half)

declare half @test_round_half(half)

declare half @test_roundeven_half(half)

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.ceil.f16(half) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.floor.f16(half) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.round.f16(half) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.roundeven.f16(half) #0

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare half @llvm.trunc.f16(half) #0

attributes #0 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
