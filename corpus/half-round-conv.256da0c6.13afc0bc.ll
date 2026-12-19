; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh,+zvbb -O1 -code-model=small
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <8 x i1> splat (i1 true)
@G.1 = global i64 0
@G.2 = global i1 false
@G.3 = global i1 false
@G.4 = global half +inf

define signext i8 @test_floor_si8(half %x) {
  %LGV2 = load half, ptr @G.4, align 2
  %C = icmp ugt <8 x i8> splat (i8 -128), splat (i8 16)
  %B = fdiv half %x, %LGV2
  %b = fptosi half %B to i8
  %C1 = icmp uge i8 1, 0
  store <8 x i1> %C, ptr @G, align 1
  store i1 %C1, ptr poison, align 1
  ret i8 %b
}

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A = alloca i64, align 8
  store i64 poison, ptr %A, align 4
  %LGV = load i64, ptr @G.1, align 4
  %a = call half @llvm.floor.f16(half %x)
  %B = ashr i64 %LGV, 0
  %C = fcmp oeq half %a, +inf
  %b = fptoui half %a to i16
  store i64 %B, ptr %A, align 4
  store i1 %C, ptr @G.3, align 1
  ret i16 %b
}

declare signext i32 @test_floor_ui32(half)

declare i64 @test_floor_ui64(half)

define signext i8 @test_ceil_si8(half %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %a = call half @llvm.ceil.f16(half %x)
  %B = fadd half %x, %a
  %b = fptosi half %a to i8
  %C = fcmp true half %x, 6.550400e+04
  %C1 = fcmp ord half %a, 4.200000e+01
  store i1 %C1, ptr poison, align 1
  store half %B, ptr @G.4, align 2
  store i1 %C, ptr %A, align 1
  ret i8 %b
}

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
