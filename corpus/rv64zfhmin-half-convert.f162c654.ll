; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -target-abi lp64f -mattr=+zfhmin -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i32 1
@G.1 = global i1 true
@G.2 = global i1 false
@G.3 = global i32 1
@G.4 = global i32 0

; Function Attrs: nounwind
define i32 @aext_fptosi(half %a) #0 {
  %1 = fptosi half %a to i32
  %B = xor i32 %1, %1
  store i32 %B, ptr @G.3, align 4
  ret i32 %1
}

; Function Attrs: nounwind
define signext i32 @sext_fptosi(half %a) #0 {
  %LGV1 = load i32, ptr @G.4, align 4
  %1 = fptosi half %a to i32
  %B = or i32 %1, %LGV1
  ret i32 %B
}

; Function Attrs: nounwind
declare zeroext i32 @zext_fptosi(half) #0

; Function Attrs: nounwind
declare i32 @aext_fptoui(half) #0

; Function Attrs: nounwind
define signext i32 @sext_fptoui(half %a) #0 {
  %C = icmp ule i64 0, -1
  %1 = fptoui half %a to i32
  store i1 %C, ptr @G.1, align 1
  ret i32 %1
}

; Function Attrs: nounwind
define zeroext i32 @zext_fptoui(half %a) #0 {
  %1 = fptoui half %a to i32
  %C = icmp uge i32 %1, -2147483648
  store i1 %C, ptr @G.2, align 1
  ret i32 %1
}

; Function Attrs: nounwind
declare i16 @bcvt_f16_to_aext_i16(half, half) #0

; Function Attrs: nounwind
declare signext i16 @bcvt_f16_to_sext_i16(half, half) #0

; Function Attrs: nounwind
declare zeroext i16 @bcvt_f16_to_zext_i16(half, half) #0

; Function Attrs: nounwind
declare half @bcvt_i64_to_f16_via_i16(i64, i64) #0

; Function Attrs: nounwind
declare half @uitofp_aext_i32_to_f16(i32) #0

; Function Attrs: nounwind
define half @uitofp_sext_i32_to_f16(i32 signext %a) #0 {
  %LGV = load i32, ptr @G, align 4
  %A = alloca i128, align 8
  %L = load i32, ptr %A, align 4
  store i128 poison, ptr %A, align 4
  %B = and i128 18446744073709551616, 0
  %1 = uitofp i32 %a to half
  %C = icmp ult i32 %L, %LGV
  store i128 %B, ptr %A, align 4
  store i1 %C, ptr @G.1, align 1
  ret half %1
}

; Function Attrs: nounwind
declare half @uitofp_zext_i32_to_f16(i32 zeroext) #0

; Function Attrs: nounwind
define half @sitofp_aext_i32_to_f16(i32 %a) #0 {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %1 = sitofp i32 %a to half
  %B = mul i32 %a, 42
  store i32 %B, ptr %A, align 4
  ret half %1
}

; Function Attrs: nounwind
declare half @sitofp_sext_i32_to_f16(i32 signext) #0

; Function Attrs: nounwind
declare half @sitofp_zext_i32_to_f16(i32 zeroext) #0

attributes #0 = { nounwind }
