; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfhmin,+f,+zbb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global bfloat 1.000000e+00
@G.1 = global i16 0
@G.2 = global i32 65536
@G.3 = global i1 true
@G.4 = global i16 0
@G.5 = global half +qnan

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

define zeroext i8 @test_floor_ui8(half %x) {
  %A6 = alloca ptr, align 8
  store ptr poison, ptr %A6, align 8
  %LGV4 = load half, ptr @G.5, align 2
  %C = fcmp une half %x, %LGV4
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %a = call half @llvm.floor.f16(half %x)
  %G = getelementptr half, ptr %A, i16 42
  %b = fptoui half %a to i8
  %C5 = fcmp ord half %x, %a
  store i1 %C, ptr %A, align 1
  store i1 %C5, ptr @G.3, align 1
  store ptr %G, ptr %A6, align 8
  ret i8 %b
}

declare zeroext i16 @test_floor_ui16(half)

declare signext i32 @test_floor_ui32(half)

declare i64 @test_floor_ui64(half)

declare signext i8 @test_ceil_si8(half)

declare signext i16 @test_ceil_si16(half)

declare signext i32 @test_ceil_si32(half)

declare i64 @test_ceil_si64(half)

declare zeroext i8 @test_ceil_ui8(half)

declare zeroext i16 @test_ceil_ui16(half)

define signext i32 @test_ceil_ui32(half %x) {
  %A7 = alloca i1, align 1
  store i1 true, ptr %A7, align 1
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV = load i16, ptr @G.1, align 2
  switch i16 %LGV, label %SW_D [
    i16 24746, label %SW_C
    i16 -3149, label %SW_C1
    i16 -30884, label %SW_C2
    i16 -23862, label %SW_C3
    i16 -8587, label %SW_C4
    i16 6333, label %SW_C5
  ]

BB:                                               ; preds = %SW_C5, %SW_C4, %SW_C3, %SW_C2, %SW_D
  %a = call half @llvm.ceil.f16(half %x)
  %b = fptoui half %a to i32
  ret i32 %b

SW_D:                                             ; preds = %SW_D, %0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %SW_D, label %BB

SW_C:                                             ; preds = %0
  %LGV6 = load i32, ptr @G.2, align 4
  ret i32 %LGV6

SW_C1:                                            ; preds = %0
  %G = getelementptr ptr, ptr %A7, i16 %LGV
  store ptr %G, ptr %A7, align 8
  ret i32 -1

SW_C2:                                            ; preds = %SW_C2, %0
  %L8 = load i1, ptr %A7, align 1
  br i1 %L8, label %BB, label %SW_C2

SW_C3:                                            ; preds = %0
  br label %BB

SW_C4:                                            ; preds = %SW_C4, %0
  %LGV9 = load i1, ptr @G.3, align 1
  br i1 %LGV9, label %SW_C4, label %BB

SW_C5:                                            ; preds = %0
  br label %BB
}

declare i64 @test_ceil_ui64(half)

declare signext i8 @test_trunc_si8(half)

declare signext i16 @test_trunc_si16(half)

declare signext i32 @test_trunc_si32(half)

define i64 @test_trunc_si64(half %x) {
  %LGV = load bfloat, ptr @G, align 2
  %B = fdiv half %x, +inf
  %a = call half @llvm.trunc.f16(half %B)
  %C = fcmp oge bfloat %LGV, +qnan
  %b = fptosi half %a to i64
  store i1 %C, ptr poison, align 1
  ret i64 %b
}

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
