; isel-diff-config: -mtriple=riscv32 -target-abi=ilp32 -verify-machineinstrs -O1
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
  %LGV1 = load i64, ptr @G.3, align 4
  %B = mul i64 -1, %LGV1
  %E = extractelement <4 x i32> splat (i32 -1), i8 -1
  %1 = icmp ne i32 %a, %b
  %2 = select i1 %1, i32 %E, i32 2
  store i64 %B, ptr @G.4, align 4
  ret i32 %2
}

declare i32 @select_eq_10000_10001(i32 signext, i32 signext)

declare i32 @select_ne_10001_10002(i32 signext, i32 signext)

declare i32 @select_slt_zero_constant1_constant2(i32 signext)

declare i32 @select_sgt_negative_one_constant1_constant2(i32 signext)

define i32 @select_nonnegative_lui_addi(i32 signext %x) {
  %LGV = load i16, ptr @G, align 2
  %B = mul i16 %LGV, 1
  %cmp = icmp sgt i32 %x, -1
  %cond = select i1 %cmp, i32 16384, i32 25
  %C = icmp ne i32 %x, %cond
  %B1 = lshr i32 %cond, %cond
  store i16 %B, ptr @G, align 2
  store i32 %B1, ptr @G.5, align 4
  store i1 %C, ptr poison, align 1
  ret i32 %cond
}

define i32 @select_nonnegative_lui_addi_swapped(i32 signext %x) {
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %B = ashr i1 true, false
  %C = icmp uge i16 42, 32767
  %cond = select i1 %C, i32 25, i32 16384
  store i1 %B, ptr %A, align 1
  ret i32 %cond
}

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

define i32 @select_0_394(i32 signext %x) {
  %A4 = alloca <8 x i1>, align 1
  store <8 x i1> poison, ptr %A4, align 1
  %LGV2 = load <8 x i8>, ptr @G.7, align 8
  %A = alloca <8 x i8>, align 8
  store <8 x i8> poison, ptr %A, align 8
  %LGV1 = load <8 x i8>, ptr @G.6, align 8
  %LGV = load i32, ptr @G.1, align 4
  %C3 = icmp sge <8 x i8> %LGV1, %LGV2
  %cmp = icmp sgt i32 %x, -1
  %C = icmp ult i32 %x, %LGV
  %B = or <8 x i8> splat (i8 -128), %LGV1
  %cond = select i1 %cmp, i32 0, i32 394
  store i1 %C, ptr poison, align 1
  store <8 x i8> %B, ptr %A, align 8
  store <8 x i1> %C3, ptr %A4, align 1
  ret i32 %cond
}

declare i32 @select_394_0(i32 signext)

declare i32 @diff_pow2_4392_4388(i32 signext)

declare i32 @diff_pow2_4000_4016(i32 signext)

attributes #0 = { nounwind }
