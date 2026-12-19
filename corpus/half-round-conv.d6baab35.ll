; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfhmin,+zvkb,+zihintpause -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 -2147483648
@G.1 = global i32 -2147483648
@G.2 = global i32 -1
@G.3 = global <8 x i8> splat (i8 127)
@G.4 = global i1 false
@G.5 = global half 6.550400e+04

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

define signext i32 @test_floor_si32(half %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = icmp uge i32 0, 42
  %a = call half @llvm.floor.f16(half %x)
  %b = fptosi half %a to i32
  store i1 %C, ptr %A, align 1
  ret i32 %b
}

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

define zeroext i16 @test_floor_ui16(half %x) {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %LGV = load i32, ptr @G.2, align 4
  %a = call half @llvm.floor.f16(half %x)
  %B3 = fmul half %a, %a
  %B = add i32 %LGV, 42
  %b = fptoui half %a to i16
  store i32 %B, ptr %A, align 4
  store half %B3, ptr @G.5, align 2
  ret i16 %b
}

define signext i32 @test_floor_ui32(half %x) {
  %A = alloca <8 x i1>, align 1
  store <8 x i1> poison, ptr %A, align 1
  %LGV = load <8 x i8>, ptr @G.3, align 8
  %C = icmp uge <8 x i8> splat (i8 -128), %LGV
  %a = call half @llvm.floor.f16(half %x)
  %b = fptoui half %a to i32
  store <8 x i1> %C, ptr %A, align 1
  ret i32 %b
}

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
  %LGV = load i32, ptr @G, align 4
  %B = sub i32 %LGV, 42
  %a = call half @llvm.trunc.f16(half %x)
  %b = fptoui half %a to i16
  store i32 %B, ptr @G.1, align 4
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
  %a = call half @llvm.roundeven.f16(half %x)
  %C = fcmp ord half %x, 6.550400e+04
  %b = fptoui half %a to i8
  store i1 %C, ptr poison, align 1
  ret i8 %b
}

declare zeroext i16 @test_roundeven_ui16(half)

define signext i32 @test_roundeven_ui32(half %x) {
  %a = call half @llvm.roundeven.f16(half %x)
  %C = fcmp une half %x, %x
  %b = fptoui half %a to i32
  store i1 %C, ptr @G.4, align 1
  ret i32 %b
}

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
