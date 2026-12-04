; isel-diff-config: -mtriple=riscv64 -mattr=+m,+zve64x,+zvl1024b,+zfinx -O1 -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global ptr poison
@G.1 = global double f0x7FEFFFFFFFFFFFFF

define <4 x i1> @load_large_vector(ptr %p) {
  %G = getelementptr <12 x ptr>, ptr %p, i16 -32768
  %LGV2 = load double, ptr @G.1, align 8
  %L = load double, ptr %G, align 8
  store ptr %G, ptr @G, align 8
  %l = load <12 x ptr>, ptr %p, align 128
  %s1 = shufflevector <12 x ptr> %l, <12 x ptr> poison, <4 x i32> <i32 0, i32 3, i32 6, i32 9>
  %C3 = fcmp false double %L, %LGV2
  %s2 = shufflevector <12 x ptr> %l, <12 x ptr> poison, <4 x i32> <i32 1, i32 4, i32 7, i32 10>
  %ret = icmp ne <4 x ptr> %s1, %s2
  store i1 %C3, ptr poison, align 1
  %C = icmp uge <4 x i32> zeroinitializer, splat (i32 42)
  store <4 x i1> %C, ptr poison, align 1
  ret <4 x i1> %ret
}
