; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+a,+m -O3
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <4 x i32> splat (i32 2147483647)

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_0_i8_monotonic(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_0_i8_acquire(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_0_i8_release(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_0_i8_acq_rel(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_0_i8_seq_cst(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_minus_1_i8_monotonic(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_minus_1_i8_acquire(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_minus_1_i8_release(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_minus_1_i8_acq_rel(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xchg_minus_1_i8_seq_cst(ptr) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_add_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_add_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_add_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_add_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_add_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_sub_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_sub_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_sub_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_sub_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_sub_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_and_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_and_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_and_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_and_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_and_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_nand_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_nand_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_nand_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_nand_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_nand_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_or_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_or_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_or_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_or_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_or_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xor_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
define i8 @atomicrmw_xor_i8_acquire(ptr %a, i8 %b) #0 {
  %LGV = load <4 x i32>, ptr @G, align 16
  %1 = atomicrmw xor ptr %a, i8 %b acquire, align 1
  %B = mul <4 x i32> %LGV, splat (i32 1)
  store <4 x i32> %B, ptr @G, align 16
  ret i8 %1
}

; Function Attrs: nounwind
declare i8 @atomicrmw_xor_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xor_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_xor_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_max_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_max_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_max_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_max_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_max_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_min_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_min_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_min_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_min_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_min_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umax_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umax_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umax_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umax_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umax_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umin_i8_monotonic(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umin_i8_acquire(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umin_i8_release(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umin_i8_acq_rel(ptr, i8) #0

; Function Attrs: nounwind
declare i8 @atomicrmw_umin_i8_seq_cst(ptr, i8) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_0_i16_monotonic(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_0_i16_acquire(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_0_i16_release(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_0_i16_acq_rel(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_0_i16_seq_cst(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_minus_1_i16_monotonic(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_minus_1_i16_acquire(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_minus_1_i16_release(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_minus_1_i16_acq_rel(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xchg_minus_1_i16_seq_cst(ptr) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_add_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_add_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_add_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_add_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_add_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_sub_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_sub_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_sub_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_sub_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_sub_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_and_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_and_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_and_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_and_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_and_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_nand_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_nand_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_nand_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_nand_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_nand_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_or_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_or_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_or_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_or_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_or_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xor_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xor_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xor_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xor_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_xor_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_max_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_max_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_max_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_max_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_max_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_min_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_min_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_min_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_min_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_min_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umax_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umax_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umax_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umax_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umax_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umin_i16_monotonic(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umin_i16_acquire(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umin_i16_release(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umin_i16_acq_rel(ptr, i16) #0

; Function Attrs: nounwind
declare i16 @atomicrmw_umin_i16_seq_cst(ptr, i16) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xchg_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xchg_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xchg_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xchg_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xchg_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_add_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_add_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_add_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_add_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_add_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_sub_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_sub_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_sub_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_sub_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_sub_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_and_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_and_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_and_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_and_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_and_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_nand_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_nand_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_nand_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_nand_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_nand_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_or_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_or_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_or_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_or_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_or_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xor_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xor_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xor_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xor_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_xor_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_max_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_max_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_max_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_max_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_max_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_min_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_min_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_min_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_min_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_min_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umax_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umax_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umax_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umax_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umax_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umin_i32_monotonic(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umin_i32_acquire(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umin_i32_release(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umin_i32_acq_rel(ptr, i32) #0

; Function Attrs: nounwind
declare i32 @atomicrmw_umin_i32_seq_cst(ptr, i32) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xchg_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xchg_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xchg_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xchg_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xchg_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_add_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_add_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_add_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_add_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_add_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_sub_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_sub_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_sub_i64_release(ptr, i64) #0

; Function Attrs: nounwind
define i64 @atomicrmw_sub_i64_acq_rel(ptr %a, i64 %b) #0 {
  %E = extractelement <2 x i64> splat (i64 1), i32 2147483647
  %1 = atomicrmw sub ptr %a, i64 %E acq_rel, align 8
  ret i64 %1
}

; Function Attrs: nounwind
declare i64 @atomicrmw_sub_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_and_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_and_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_and_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_and_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_and_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_nand_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_nand_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_nand_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_nand_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_nand_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_or_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_or_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_or_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_or_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_or_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xor_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xor_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xor_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xor_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_xor_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_max_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_max_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_max_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_max_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_max_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_min_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_min_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_min_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_min_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_min_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umax_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umax_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umax_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umax_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umax_i64_seq_cst(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umin_i64_monotonic(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umin_i64_acquire(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umin_i64_release(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umin_i64_acq_rel(ptr, i64) #0

; Function Attrs: nounwind
declare i64 @atomicrmw_umin_i64_seq_cst(ptr, i64) #0

attributes #0 = { nounwind }
