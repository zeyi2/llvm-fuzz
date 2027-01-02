; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zvbb,+zve64d -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i1> splat (i1 true)
@G.1 = global i64 0
@G.2 = global i1 false
@G.3 = global i8 0
@G.4 = global i1 false
@G.5 = global i128 0
@G.6 = global i64 0
@G.7 = global float +qnan
@G.8 = global i32 0

define signext i8 @test_floor_si8(half %x) {
  %LGV1 = load float, ptr @G.7, align 4
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %LGV4 = load i64, ptr @G.6, align 4
  %LGV = load i128, ptr @G.5, align 4
  %C = icmp ugt <8 x i8> splat (i8 -128), splat (i8 16)
  %B = udiv i64 -9223372036854775808, 0
  %C2 = fcmp ord half %x, %x
  %B1 = mul i128 0, %LGV
  %a = call half @llvm.floor.f16(half %x)
  %b = fptosi half %a to i8
  %B3 = shl i1 %C2, false
  store <8 x i1> %C, ptr @G, align 1
  store i1 %B3, ptr @G.2, align 1
  store i64 %B, ptr @G.1, align 4
  store i128 %B1, ptr @G.5, align 4
  %C4 = fcmp false float f0x7F7FFFFF, %LGV1
  store i1 %C4, ptr @G.2, align 1
  %B5 = xor i64 1, %LGV4
  store i64 %B5, ptr %A, align 4
  ret i8 %b
}

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A2 = alloca i1, align 1
  store i1 false, ptr %A2, align 1
  %A = alloca i64, align 8
  %L = load half, ptr %A, align 2
  %B4 = fsub half %x, %x
  store i64 poison, ptr %A, align 4
  %LGV = load i64, ptr @G.1, align 4
  %a = call half @llvm.floor.f16(half %x)
  %B = ashr i64 %LGV, 0
  %L3 = load i1, ptr %A2, align 1
  br i1 %L3, label %T, label %F

BB:                                               ; preds = %F, %T
  %b = fptoui half %a to i16
  %C = fcmp uge half %B4, %L
  store i64 %B, ptr %A, align 4
  store i1 %C, ptr @G.4, align 1
  %C6 = icmp ugt i16 %b, 0
  store i1 %C6, ptr %A2, align 1
  ret i16 %b

T:                                                ; preds = %0
  %C5 = icmp ugt i64 %B, %LGV
  %C1 = icmp eq i64 %LGV, -1
  store i1 %C5, ptr poison, align 1
  store i1 %C1, ptr poison, align 1
  br label %BB

F:                                                ; preds = %0
  %C3 = fcmp ugt half 4.200000e+01, %x
  store i1 %C3, ptr %A2, align 1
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

define half @test_roundeven_half(half %x) {
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %G = getelementptr half, ptr %A, i64 -1
  %L7 = load i32, ptr %G, align 4
  %a = call half @llvm.roundeven.f16(half %x)
  %B = xor i32 65536, %L7
  %C = fcmp uno half %a, %a
  %L = load i1, ptr %A, align 1
  store i32 %B, ptr @G.8, align 4
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F
  %C1 = icmp ule i8 16, 127
  store i1 %C, ptr poison, align 1
  %C2 = icmp sge i1 %C, %C1
  store i1 %C1, ptr @G.4, align 1
  store i1 %C2, ptr @G.4, align 1
  ret half %a

T:                                                ; preds = %0
  %C4 = fcmp ord half %x, %x
  store i1 %C4, ptr %G, align 1
  ret half +qnan

F:                                                ; preds = %0
  %C3 = fcmp uge half %a, %a
  store i1 %C3, ptr @G.2, align 1
  br label %BB
}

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
