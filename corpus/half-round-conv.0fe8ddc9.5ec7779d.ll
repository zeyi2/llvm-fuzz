; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfhmin,+zba,+zicond -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global half 1.000000e+00
@G.1 = global i1 true
@G.2 = global i32 1
@G.3 = global i32 2147483647
@G.4 = global half 4.200000e+01
@G.5 = global i1 false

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

declare i64 @test_trunc_si64(half)

declare zeroext i8 @test_trunc_ui8(half)

define zeroext i16 @test_trunc_ui16(half %x) {
  %LGV2 = load half, ptr @G.4, align 2
  %A = alloca i32, align 4
  %L4 = load i64, ptr %A, align 4
  %G5 = getelementptr half, ptr %A, i64 %L4
  %L = load i64, ptr %A, align 4
  %G = getelementptr half, ptr %A, i64 %L
  store i32 poison, ptr %G, align 4
  %LGV1 = load i32, ptr @G.3, align 4
  %LGV = load i32, ptr @G.2, align 4
  %C = fcmp ogt half %x, %LGV2
  %a = call half @llvm.trunc.f16(half %x)
  %B = sub i32 %LGV, %LGV1
  %b = fptoui half %a to i16
  store i32 %B, ptr %A, align 4
  store i1 %C, ptr poison, align 1
  store ptr %G5, ptr %G, align 8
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

define zeroext i8 @test_roundeven_ui8(half %x) {
  %LGV2 = load i1, ptr @G.5, align 1
  %LGV = load half, ptr @G, align 2
  %a = call half @llvm.roundeven.f16(half %x)
  br i1 %LGV2, label %T, label %F

BB:                                               ; preds = %F, %T
  %C = fcmp uno half %a, %LGV
  %C1 = fcmp olt half %x, 5.960460e-08
  %b = fptoui half %a to i8
  store i1 %C, ptr @G.1, align 1
  store i1 %C1, ptr @G.1, align 1
  ret i8 %b

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
}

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
