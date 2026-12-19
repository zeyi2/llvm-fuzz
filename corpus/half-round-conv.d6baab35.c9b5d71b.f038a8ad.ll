; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -target-abi=ilp32f -mattr=+zfhmin,+zihintpause -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 -2147483648
@G.1 = global i32 -2147483648
@G.2 = global i32 -1
@G.3 = global <8 x i8> splat (i8 127)
@G.4 = global i1 false
@G.5 = global half 6.550400e+04
@G.6 = global float 4.200000e+01
@G.7 = global i1 true
@G.8 = global i32 0
@G.9 = global half 6.550400e+04

declare signext i8 @test_floor_si8(half)

declare signext i16 @test_floor_si16(half)

define signext i32 @test_floor_si32(half %x) {
  %LGV = load half, ptr @G.9, align 2
  %C1 = fcmp one half %x, %LGV
  %A = alloca i1, align 1
  %L2 = load i1, ptr %A, align 1
  store i1 poison, ptr %A, align 1
  %C = icmp uge i32 0, 42
  %a = call half @llvm.floor.f16(half %x)
  %b = fptosi half %a to i32
  %B = lshr i1 false, %L2
  store i1 %C, ptr %A, align 1
  store i1 %C1, ptr %A, align 1
  store i1 %B, ptr @G.4, align 1
  ret i32 %b
}

declare i64 @test_floor_si64(half)

declare zeroext i8 @test_floor_ui8(half)

declare zeroext i16 @test_floor_ui16(half)

define signext i32 @test_floor_ui32(half %x) {
  %A = alloca <8 x i1>, align 1
  %L = load half, ptr %A, align 2
  store <8 x i1> poison, ptr %A, align 1
  %LGV = load <8 x i8>, ptr @G.3, align 8
  %C1 = fcmp une half %x, %L
  %C = icmp uge <8 x i8> splat (i8 -128), %LGV
  %C2 = fcmp uno half %x, %L
  %a = call half @llvm.floor.f16(half %x)
  %b = fptoui half %a to i32
  store <8 x i1> %C, ptr %A, align 1
  store i1 %C1, ptr poison, align 1
  store i1 %C2, ptr @G.7, align 1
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
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %LGV = load i32, ptr @G, align 4
  %B3 = srem i32 %LGV, 0
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  %B = sub i32 %LGV, 42
  %a = call half @llvm.trunc.f16(half %x)
  %b = fptoui half %a to i16
  store i32 %B, ptr @G.1, align 4
  store i32 %B3, ptr @G.8, align 4
  ret i16 %b

T:                                                ; preds = %0
  br label %BB

F:                                                ; preds = %0
  br label %BB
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
  %LGV = load float, ptr @G.6, align 4
  %a = call half @llvm.roundeven.f16(half %x)
  %I = insertelement <4 x i32> splat (i32 42), i32 0, i16 1
  %C2 = fcmp ult half %a, %a
  %C = fcmp ord half %x, 6.550400e+04
  %C1 = fcmp ugt float +qnan, %LGV
  %b = fptoui half %a to i8
  store i1 %C, ptr poison, align 1
  store i1 %C1, ptr @G.7, align 1
  store <4 x i32> %I, ptr poison, align 16
  %B = mul <4 x i32> %I, %I
  store i1 %C2, ptr @G.7, align 1
  store <4 x i32> %B, ptr poison, align 16
  ret i8 %b
}

declare zeroext i16 @test_roundeven_ui16(half)

define signext i32 @test_roundeven_ui32(half %x) {
  %a = call half @llvm.roundeven.f16(half %x)
  %C = fcmp une half %x, %x
  %B1 = fsub half %a, %x
  %b = fptoui half %a to i32
  %B = fmul bfloat +inf, 9.183550e-41
  store i1 %C, ptr @G.4, align 1
  store bfloat %B, ptr poison, align 2
  store half %B1, ptr @G.5, align 2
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
