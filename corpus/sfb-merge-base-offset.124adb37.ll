; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+short-forward-branch-iload -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@ga = global [16 x i8] zeroinitializer, align 8
@G = global i32 65536
@G.1 = global i1 true
@G.2 = global <4 x i32> zeroinitializer

declare i64 @load_cond_ga_dword(i64, i32, i32)

declare i64 @load_cond_ga_word_sext(i64, i32, i32)

define i64 @load_cond_ga_word_zext(i64 %a, i32 %b, i32 %c) {
  %addr = getelementptr i8, ptr @ga, i32 12
  %val = load i32, ptr %addr, align 4
  %ext = zext i32 %val to i64
  %cmp = icmp eq i32 %b, %c
  %cmv = select i1 %cmp, i64 %ext, i64 %a
  store i1 %cmp, ptr @G.1, align 1
  ret i64 %cmv
}

declare i32 @load_cond_ga_word(i32, i32, i32)

declare i32 @load_cond_ga_half_sext(i32, i32, i32)

declare i32 @load_cond_ga_half_zext(i32, i32, i32)

define i32 @load_cond_ga_byte_sext(i32 %a, i32 %b, i32 %c) {
  %addr = getelementptr i8, ptr @ga, i32 7
  %L1 = load <4 x i32>, ptr %addr, align 16
  %val = load i8, ptr %addr, align 1
  %ext = sext i8 %val to i32
  %cmp = icmp eq i32 %b, %c
  %cmv = select i1 %cmp, i32 %ext, i32 %a
  %B = xor <4 x i32> splat (i32 65536), %L1
  store <4 x i32> %B, ptr @G.2, align 16
  ret i32 %cmv
}

define i32 @load_cond_ga_byte_zext(i32 %a, i32 %b, i32 %c) {
  %LGV = load i32, ptr @G, align 4
  %addr = getelementptr i8, ptr @ga, i32 7
  %C = icmp eq i32 %b, %LGV
  %val = load i8, ptr %addr, align 1
  %ext = zext i8 %val to i32
  %cmp = icmp eq i32 %b, %c
  %cmv = select i1 %cmp, i32 %ext, i32 %a
  store i1 %C, ptr @G.1, align 1
  ret i32 %cmv
}

declare i32 @load_cond_ga_word_imm(i32, i32)

declare i32 @load_cond_ga_word_addr_cond(i32, ptr)

define i32 @load_cond_ga_word_addr_cond_imm(i32 %a) {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %addr = getelementptr i8, ptr @ga, i32 4
  %L = load i32, ptr %addr, align 4
  %val = load i32, ptr %addr, align 4
  %cmp = icmp ne ptr %addr, null
  %cmv = select i1 %cmp, i32 %val, i32 %a
  %B = lshr i32 %L, %cmv
  store i32 %B, ptr %A, align 4
  ret i32 %cmv
}

define i32 @load_cond_ga_word_addr_false(i32 %a, i32 %b) {
  %addr = getelementptr i8, ptr @ga, i32 4
  %val = load i32, ptr %addr, align 4
  %cmp = icmp ne i32 %a, %b
  %addr_int = ptrtoint ptr @ga to i32
  %cmv = select i1 %cmp, i32 %val, i32 %addr_int
  %B = xor i32 %b, %cmv
  ret i32 %B
}
