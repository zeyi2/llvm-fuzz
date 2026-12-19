; isel-diff-config: -mtriple=riscv64 -verify-machineinstrs -mattr=+zihintpause,+zicsr,+zba -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float 1.000000e+00
@G.1 = global i1 false
@G.2 = global float 1.401300e-45
@G.3 = global i1 false
@G.4 = global i128 0
@G.5 = global i128 -1

; Function Attrs: nounwind
define i64 @test_builtin_readsteadycounter() #0 {
  %LGV2 = load i128, ptr @G.4, align 4
  %LGV1 = load float, ptr @G.2, align 4
  %C = fcmp one float +qnan, +qnan
  %LGV = load float, ptr @G, align 4
  %C2 = fcmp false float %LGV, %LGV1
  %1 = tail call i64 @llvm.readsteadycounter()
  %B4 = urem i1 %C2, true
  %B = lshr i64 %1, %1
  store i1 %C2, ptr @G.1, align 1
  %B5 = shl i128 -170141183460469231731687303715884105728, %LGV2
  store i1 %B4, ptr @G.1, align 1
  store i1 %C, ptr @G.3, align 1
  %B3 = add i128 18446744073709551616, %LGV2
  store i128 %B3, ptr @G.5, align 4
  store i128 %B5, ptr @G.4, align 4
  ret i64 %B
}

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare i64 @llvm.readsteadycounter() #1

attributes #0 = { nounwind }
attributes #1 = { nocallback nofree nosync nounwind willreturn }
