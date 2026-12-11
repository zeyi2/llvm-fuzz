; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfh -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 1)
@G.1 = global <4 x i1> zeroinitializer
@G.2 = global i1 false

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

declare signext i32 @test_floor_si32(half)

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

declare zeroext i16 @test_floor_ui16(half)

define signext i32 @test_floor_ui32(half %x) {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %a = call half @llvm.floor.f16(half %x)
  %b = fptoui half %a to i32
  store i32 %b, ptr %A, align 4
  ret i32 %b
}

declare i64 @test_floor_ui64(half)

declare signext i8 @test_ceil_si8(half)

define signext i16 @test_ceil_si16(half %x) {
  %LGV = load <4 x i32>, ptr @G, align 16
  %a = call half @llvm.ceil.f16(half %x)
  %C = icmp ne <4 x i32> splat (i32 -2147483648), %LGV
  %b = fptosi half %a to i16
  store <4 x i1> %C, ptr @G.1, align 1
  ret i16 %b
}

declare signext i32 @test_ceil_si32(half)

declare i64 @test_ceil_si64(half)

declare zeroext i8 @test_ceil_ui8(half)

declare zeroext i16 @test_ceil_ui16(half)

declare signext i32 @test_ceil_ui32(half)

declare i64 @test_ceil_ui64(half)

define signext i8 @test_trunc_si8(half %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %a = call half @llvm.trunc.f16(half %x)
  %C = fcmp uno half %a, %x
  %b = fptosi half %a to i8
  store i1 %C, ptr %A, align 1
  ret i8 %b
}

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

define zeroext i16 @test_roundeven_ui16(half %x) {
  %a = call half @llvm.roundeven.f16(half %x)
  %C = fcmp ult half %a, %a
  %b = fptoui half %a to i16
  store i1 %C, ptr @G.2, align 1
  ret i16 %b
}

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
