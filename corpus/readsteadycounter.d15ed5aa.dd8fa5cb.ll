; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zihintpause,+zicsr,+zvbb -O2
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float 1.000000e+00
@G.1 = global i1 false
@G.2 = global float 1.401300e-45
@G.3 = global i1 false
@G.4 = global i32 -2147483648

; Function Attrs: nounwind
define i64 @test_builtin_readsteadycounter() #0 {
  %A = alloca i32, align 4
  store i32 poison, ptr %A, align 4
  %LGV4 = load i32, ptr @G.4, align 4
  %LGV1 = load float, ptr @G.2, align 4
  %C = fcmp one float +qnan, +qnan
  %B7 = or i32 %LGV4, 0
  %B3 = and i1 %C, %C
  %LGV = load float, ptr @G, align 4
  %C2 = fcmp false float %LGV, %LGV1
  %1 = tail call i64 @llvm.readsteadycounter()
  %B5 = shl i32 -2147483648, %LGV4
  %B4 = urem i1 %C2, true
  %B = lshr i64 %1, %1
  store i1 %C2, ptr @G.1, align 1
  store i1 %B4, ptr @G.1, align 1
  store i1 %C, ptr @G.3, align 1
  store i1 %B3, ptr @G.3, align 1
  store i32 %B5, ptr @G.4, align 4
  store i32 %B7, ptr %A, align 4
  ret i64 %B
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare i64 @llvm.readsteadycounter() #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
