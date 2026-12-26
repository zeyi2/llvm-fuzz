; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32 -verify-machineinstrs -mattr=+zve32x -O2 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i32 0
@G.2 = global i1 true
@G.3 = global i64 1
@G.4 = global i64 42
@G.5 = global i32 65536
@G.6 = global <8 x i8> splat (i8 1)
@G.7 = global <8 x i8> splat (i8 -128)
@G.8 = global i1 false
@G.9 = global <2 x i64> splat (i64 42)
@G.10 = global i64 -9223372036854775808
@G.11 = global i1 false

; Function Attrs: nounwind
declare signext i32 @select_const_int_easy(i1 zeroext) #0

; Function Attrs: nounwind
declare signext i32 @select_const_int_one_away(i1 zeroext) #0

; Function Attrs: nounwind
declare signext i32 @select_const_int_pow2_zero(i1 zeroext) #0

; Function Attrs: nounwind
declare i64 @select_shl_sra(i1 zeroext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_const_int_harder(i1 zeroext) #0

; Function Attrs: nounwind
declare float @select_const_fp(i1 zeroext) #0

; Function Attrs: nounwind
declare signext i32 @select_eq_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_ne_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_sgt_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_slt_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_sge_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_sle_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_ugt_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_ult_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_uge_zero_negone(i32 signext, i32 signext) #0

; Function Attrs: nounwind
declare signext i32 @select_ule_zero_negone(i32 signext, i32 signext) #0

declare i32 @select_eq_1_2(i32 signext, i32 signext)

define i32 @select_ne_1_2(i32 signext %a, i32 signext %b) {
  %LGV = load i64, ptr @G.10, align 4
  %C4 = icmp sle i32 %a, %b
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = icmp ne i32 %b, -2147483648
  %LGV1 = load i64, ptr @G.3, align 4
  %B = mul i64 -1, %LGV1
  %C2 = icmp eq i64 %B, %LGV
  %E = extractelement <4 x i32> splat (i32 -1), i8 -1
  %1 = select i1 %C, i32 %E, i32 2
  %C1 = fcmp false bfloat 4.200000e+01, 1.000000e+00
  store i64 %B, ptr @G.4, align 4
  store i1 %C1, ptr %A, align 1
  store i1 %C2, ptr @G.11, align 1
  %B2 = srem <2 x i64> splat (i64 -1), splat (i64 1)
  store <2 x i64> %B2, ptr @G.9, align 16
  store i1 %C4, ptr @G.11, align 1
  ret i32 %1
}

declare i32 @select_eq_10000_10001(i32 signext, i32 signext)

declare i32 @select_ne_10001_10002(i32 signext, i32 signext)

declare i32 @select_slt_zero_constant1_constant2(i32 signext)

declare i32 @select_sgt_negative_one_constant1_constant2(i32 signext)

declare i32 @select_nonnegative_lui_addi(i32 signext)

declare i32 @select_nonnegative_lui_addi_swapped(i32 signext)

declare i32 @diff_shl_addi(i32 signext)

declare i32 @diff_shl_addi2(i32 signext)

declare i32 @diff_pow2_24_16(i32 signext)

declare i32 @diff_pow2_16_24(i32 signext)

declare i32 @zext_or_constant(i32 signext)

declare i32 @zext_or_constant2(i32 signext)

declare i32 @sext_or_constant(i32 signext)

declare i32 @sext_or_constant2(i32 signext)

declare i32 @select_0_6(i32 signext)

declare i32 @select_6_0(i32 signext)

declare i32 @select_0_394(i32 signext)

declare i32 @select_394_0(i32 signext)

declare i32 @diff_pow2_4392_4388(i32 signext)

declare i32 @diff_pow2_4000_4016(i32 signext)

attributes #0 = { nounwind }
