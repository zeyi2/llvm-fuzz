; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zihintpause,+zicsr,+zve64d -O3 -code-model=medium
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float 1.000000e+00
@G.1 = global i1 false
@G.2 = global float 1.401300e-45
@G.3 = global i1 false

; Function Attrs: nounwind
define i64 @test_builtin_readsteadycounter() #0 {
  %A = alloca i1, align 1
  store i1 false, ptr %A, align 1
  %LGV2 = load i1, ptr @G.1, align 1
  %LGV1 = load float, ptr @G.2, align 4
  %C = fcmp one float +qnan, +qnan
  %LGV = load float, ptr @G, align 4
  %C2 = fcmp false float %LGV, %LGV1
  %1 = tail call i64 @llvm.readsteadycounter()
  %B4 = urem i1 %C2, true
  %B = lshr i64 %1, %1
  store i1 %C2, ptr @G.1, align 1
  %L = load i1, ptr %A, align 1
  br i1 %L, label %T, label %F

BB:                                               ; preds = %F
  store i1 %B4, ptr @G.1, align 1
  store i1 %C, ptr @G.3, align 1
  ret i64 %B

T:                                                ; preds = %0
  ret i64 4294967296

F:                                                ; preds = %0
  br label %BB
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare i64 @llvm.readsteadycounter() #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
