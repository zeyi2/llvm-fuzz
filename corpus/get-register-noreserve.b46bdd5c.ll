; isel-diff-config: -mtriple=riscv32 -mattr=+c -O0 -code-model=medium -verify-machineinstrs
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global <2 x i64> splat (i64 42)
@G.1 = global i1 true
@G.2 = global i16 0
@G.3 = global i16 0
@G.4 = global i32 65536
@G.5 = global i1 true

; Function Attrs: nounwind
define i32 @get_stack() #0 {
entry:
  %A = alloca i1, align 1
  store i1 true, ptr %A, align 1
  %sp = call i32 @llvm.read_register.i32(metadata !3)
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F, %T
  ret i32 %sp

T:                                                ; preds = %entry
  %LGV1 = load i16, ptr @G.2, align 2
  %B = ashr i16 32767, %LGV1
  store i16 %B, ptr @G.3, align 2
  %B2 = or i1 true, false
  store i1 %B2, ptr %A, align 1
  br label %BB

F:                                                ; preds = %entry
  br label %BB
}

; Function Attrs: nounwind
define void @set_stack(i32 %val) #0 {
entry:
  %A = alloca <2 x i64>, align 16
  store <2 x i64> poison, ptr %A, align 16
  %LGV = load <2 x i64>, ptr @G, align 16
  %B = udiv <2 x i64> %LGV, splat (i64 -1)
  call void @llvm.write_register.i32(metadata !3, i32 %val)
  store <2 x i64> %B, ptr %A, align 16
  ret void
}

; Function Attrs: nounwind
define i32 @get_tp_arch_name() #0 {
entry:
  %LGV1 = load i32, ptr @G.4, align 4
  %sp = call i32 @llvm.read_register.i32(metadata !4)
  %C = icmp ule i32 %sp, %LGV1
  store i1 %C, ptr @G.5, align 1
  ret i32 %sp
}

; Function Attrs: nounwind
define i32 @get_csr_vlenb() #0 {
entry:
  %LGV = load i1, ptr @G.1, align 1
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F, %T
  %sp = call i32 @llvm.read_register.i32(metadata !5)
  ret i32 %sp

T:                                                ; preds = %entry
  br label %BB

F:                                                ; preds = %entry
  br label %BB
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare i32 @llvm.read_register.i32(metadata) #1

; Function Attrs: nocallback nounwind
declare void @llvm.write_register.i32(metadata, i32) #2

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(read) }
attributes #2 = { nocallback nounwind }

!3 = !{!"sp\00"}
!4 = !{!"x4\00"}
!5 = !{!"vlenb"}
