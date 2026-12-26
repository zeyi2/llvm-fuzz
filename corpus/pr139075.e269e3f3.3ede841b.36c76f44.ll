; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+v,+zvl16384b,+zfhmin,+zbb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i128 0
@G.1 = global ptr poison
@G.2 = global i1 true
@G.3 = global i1 false
@G.4 = global i1 false
@G.5 = global double +qnan
@G.6 = global ptr poison
@G.7 = global bfloat +inf

define void @a(ptr %0, ptr %1) {
  %A3 = alloca i1, align 1
  store i1 poison, ptr %A3, align 1
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %LGV = load i1, ptr @G.2, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %0, ptr align 4 %1, i64 2048, i1 false)
  %G = getelementptr i128, ptr %0, i128 -1
  %L10 = load i1, ptr %G, align 1
  %L = load i1, ptr %G, align 1
  %C11 = icmp ule i1 %L, %L10
  store ptr %G, ptr @G.1, align 8
  %B = lshr i1 %LGV, %L
  store i1 %B, ptr %A, align 1
  %G14 = getelementptr ptr, ptr %1, i1 %B
  %G13 = getelementptr ptr, ptr %G14, i1 %LGV
  store ptr %G14, ptr %G13, align 8
  br i1 %C11, label %T, label %F

BB:                                               ; preds = %T
  %G6 = getelementptr i1, ptr %G13, i64 4294967296
  %B2 = sub i1 %B4, false
  store i1 %B2, ptr %A3, align 1
  store ptr %G6, ptr @G.6, align 8
  store ptr %G6, ptr %G12, align 8
  ret void

T:                                                ; preds = %2
  %LGV3 = load i1, ptr @G.4, align 1
  %G12 = getelementptr i1, ptr %1, i1 %L10
  %B4 = and i1 %LGV3, %LGV
  store i1 %B4, ptr %A, align 1
  store ptr %G12, ptr @G.1, align 8
  br label %BB

F:                                                ; preds = %2
  %LGV7 = load bfloat, ptr @G.7, align 2
  %LGV1 = load double, ptr @G.5, align 8
  %C10 = fcmp une double %LGV1, %LGV1
  %C5 = icmp sle i1 %B, %C10
  %G8 = getelementptr double, ptr %A, i1 %B
  %L6 = load bfloat, ptr %G8, align 2
  %C = fcmp ogt double %LGV1, 4.200000e+01
  store i1 %C, ptr %G8, align 1
  store i1 %C5, ptr %A3, align 1
  %C8 = fcmp true bfloat %L6, %LGV7
  store i1 %C8, ptr poison, align 1
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #0

attributes #0 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
