; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi=lp64f -mattr=+zfh,+zbb,+zbs -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 false
@G.1 = global i128 170141183460469231731687303715884105727
@G.2 = global half 4.200000e+01
@G.3 = global half 0.000000e+00
@G.4 = global ptr poison
@G.5 = global i64 4294967296

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A3 = alloca ptr, align 8
  store ptr poison, ptr %A3, align 8
  %LGV = load i128, ptr @G.1, align 4
  %A1 = alloca i1, align 1
  store i1 false, ptr %A1, align 1
  %C2 = fcmp uno bfloat 1.000000e+00, 1.000000e+00
  %B = fdiv half %x, %x
  %A = alloca i1, align 1
  %G = getelementptr ptr, ptr %A, i128 %LGV
  %L2 = load i1, ptr %A1, align 1
  store ptr %G, ptr %A3, align 8
  store half %B, ptr @G.3, align 2
  br i1 %C2, label %T, label %F

BB:                                               ; preds = %F, %T
  %LGV4 = load i64, ptr @G.5, align 4
  store i1 poison, ptr %A, align 1
  %B5 = sub i64 9223372036854775807, %LGV4
  %a = call half @llvm.floor.f16(half %x)
  %C = fcmp uno float +qnan, f0x7F7FFFFF
  %C1 = fcmp ugt half %x, 4.200000e+01
  %b = fptoui half %a to i16
  store i1 %C, ptr @G, align 1
  store i1 %C1, ptr %A, align 1
  store i64 %B5, ptr %A3, align 4
  ret i16 %b

T:                                                ; preds = %0
  %LGV5 = load half, ptr @G.2, align 2
  %C6 = fcmp olt half %x, %LGV5
  store i1 %C6, ptr %A3, align 1
  br label %BB

F:                                                ; preds = %0
  %G8 = getelementptr half, ptr %A3, i1 %L2
  store ptr %G8, ptr @G.4, align 8
  br label %BB
}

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

declare i64 @test_trunc_si64(half)

declare zeroext i8 @test_trunc_ui8(half)

declare zeroext i16 @test_trunc_ui16(half)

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
