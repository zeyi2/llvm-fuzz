; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zve32x -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global ptr addrspace(1) poison
@G.1 = global i64 4294967296
@G.2 = global <2 x i64> splat (i64 42)
@G.3 = global ptr poison
@G.4 = global i1 true
@G.5 = global i1 false

define void @cast0(ptr addrspace(1) %ptr) {
  %B = xor i8 42, -1
  %LGV = load i1, ptr @G.4, align 1
  %G2 = getelementptr ptr addrspace(1), ptr addrspace(1) %ptr, i32 0
  %ptr0 = addrspacecast ptr addrspace(1) %ptr to ptr
  %L = load i16, ptr %ptr0, align 2
  %G = getelementptr ptr, ptr addrspace(1) %ptr, i16 %L
  store i32 0, ptr %ptr0, align 4
  store ptr addrspace(1) %G, ptr @G, align 8
  %C = icmp slt i1 false, %LGV
  store ptr addrspace(1) %G2, ptr @G, align 8
  store i1 %C, ptr @G.5, align 1
  store i8 %B, ptr addrspace(1) %G, align 1
  ret void
}

define void @cast1(ptr %ptr) {
  %LGV1 = load i64, ptr @G.1, align 4
  %castptr = addrspacecast ptr %ptr to ptr addrspace(10)
  %L2 = load <2 x i64>, ptr addrspace(10) %castptr, align 16
  %G = getelementptr ptr addrspace(10), ptr %ptr, i64 %LGV1
  %B = ashr i64 9223372036854775807, %LGV1
  call void @foo(ptr addrspace(10) %castptr)
  %B3 = or <2 x i64> zeroinitializer, %L2
  store i64 %B, ptr poison, align 4
  store <2 x i64> %B3, ptr @G.2, align 16
  store ptr %G, ptr @G.3, align 8
  ret void
}

declare void @foo(ptr addrspace(10))
