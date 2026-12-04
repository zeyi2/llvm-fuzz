; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+m,+v,+zihintpause,+zfa -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

declare fastcc <vscale x 4 x i8> @ret_nxv4i8(ptr)

declare fastcc <vscale x 4 x i32> @ret_nxv4i32(ptr)

declare fastcc <vscale x 8 x i32> @ret_nxv8i32(ptr)

declare fastcc <vscale x 16 x i64> @ret_nxv16i64(ptr)

declare fastcc <vscale x 8 x i1> @ret_mask_nxv8i1(ptr)

declare fastcc <vscale x 32 x i1> @ret_mask_nxv32i1(ptr)

declare fastcc <vscale x 64 x i32> @ret_split_nxv64i32(ptr)

declare fastcc <vscale x 128 x i32> @ret_split_nxv128i32(ptr)

declare fastcc <vscale x 4 x i8> @ret_nxv4i8_param_nxv4i8_nxv4i8(<vscale x 4 x i8>, <vscale x 4 x i8>)

declare fastcc <vscale x 4 x i64> @ret_nxv4i64_param_nxv4i64_nxv4i64(<vscale x 4 x i64>, <vscale x 4 x i64>)

declare fastcc <vscale x 8 x i1> @ret_nxv8i1_param_nxv8i1_nxv8i1(<vscale x 8 x i1>, <vscale x 8 x i1>)

declare fastcc <vscale x 32 x i1> @ret_nxv32i1_param_nxv32i1_nxv32i1(<vscale x 32 x i1>, <vscale x 32 x i1>)

define fastcc <vscale x 32 x i32> @ret_nxv32i32_param_nxv32i32_nxv32i32_nxv32i32_i32(<vscale x 32 x i32> %x, <vscale x 32 x i32> %y, <vscale x 32 x i32> %z, i32 %w) {
  %r = add <vscale x 32 x i32> %x, %y
  %s = add <vscale x 32 x i32> %r, %z
  %head = insertelement <vscale x 32 x i32> poison, i32 %w, i32 0
  %B = shl <vscale x 32 x i32> %s, %head
  ret <vscale x 32 x i32> %B
}

declare <vscale x 32 x i32> @ext2(<vscale x 32 x i32>, <vscale x 32 x i32>, i32, i32)

declare <vscale x 32 x i32> @ext3(<vscale x 32 x i32>, <vscale x 32 x i32>, <vscale x 32 x i32>, i32, i32)

declare fastcc <vscale x 32 x i32> @ret_nxv32i32_call_nxv32i32_nxv32i32_i32(<vscale x 32 x i32>, <vscale x 32 x i32>, i32)

declare fastcc <vscale x 32 x i32> @ret_nxv32i32_call_nxv32i32_nxv32i32_nxv32i32_i32(<vscale x 32 x i32>, <vscale x 32 x i32>, <vscale x 32 x i32>, i32)

declare fastcc <vscale x 32 x i32> @vector_arg_indirect_stack(i32, i32, i32, i32, i32, i32, i32, i32, <vscale x 32 x i32>, <vscale x 32 x i32>, <vscale x 32 x i32>, i32)

declare fastcc <vscale x 32 x i32> @pass_vector_arg_indirect_stack(<vscale x 32 x i32>, <vscale x 32 x i32>, <vscale x 32 x i32>)

declare fastcc <vscale x 16 x i32> @vector_arg_indirect_stack_no_gpr(i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, <vscale x 16 x i32>, <vscale x 16 x i32>, <vscale x 16 x i32>)

declare fastcc <vscale x 16 x i32> @pass_vector_arg_indirect_stack_no_gpr(<vscale x 16 x i32>, <vscale x 16 x i32>, <vscale x 16 x i32>)
