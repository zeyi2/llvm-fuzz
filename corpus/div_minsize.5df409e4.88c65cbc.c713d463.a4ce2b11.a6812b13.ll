; isel-diff-config: -mtriple=riscv32 -verify-machineinstrs -mattr=+zba,+zdinx,+zvkb -O1
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i16 0
@G.1 = global i1 false
@G.2 = global float 4.200000e+01
@G.3 = global i256 0
@G.4 = global i32 65536
@G.5 = global i64 1
@G.6 = global <4 x float> splat (float 1.000000e+00)

; Function Attrs: minsize nounwind
declare i32 @testsize1(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize2(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize3(i32) #0

; Function Attrs: minsize nounwind
declare i32 @testsize4(i32) #0

; Function Attrs: minsize nounwind
declare i128 @i128_sdiv(i128) #0

; Function Attrs: minsize nounwind
define i256 @i256_sdiv(i256 %arg0) #0 {
  %B = sub i256 %arg0, %arg0
  %LGV9 = load <4 x float>, ptr @G.6, align 16
  %A = alloca i256, align 8
  %C13 = icmp eq i256 %arg0, %arg0
  %A4 = alloca i1, align 1
  %B7 = or i256 %arg0, %arg0
  %div = sdiv i256 %arg0, 4
  %LGV6 = load i64, ptr @G.5, align 4
  store i256 %B7, ptr @G.3, align 4
  %B2 = and i256 %arg0, %B
  store i256 poison, ptr %A, align 4
  %LGV = load float, ptr @G.2, align 4
  %L = load i32, ptr %A4, align 4
  store i256 %B2, ptr %A, align 4
  store i1 poison, ptr %A4, align 1
  %G = getelementptr ptr, ptr %A, i32 %L
  store ptr %G, ptr poison, align 8
  %LGV2 = load i32, ptr @G.4, align 4
  %A3 = alloca i1, align 1
  %C6 = icmp sle i256 %arg0, %div
  store i1 %C6, ptr @G.1, align 1
  %C = icmp ule i32 %L, %LGV2
  %L5 = load i64, ptr %A3, align 4
  store i1 poison, ptr %A3, align 1
  %L10 = load <4 x float>, ptr %A3, align 16
  %B11 = fadd <4 x float> %LGV9, %L10
  store <4 x float> %B11, ptr %A, align 16
  %C3 = fcmp une float %LGV, 4.200000e+01
  store i1 %C3, ptr %A4, align 1
  store i1 %C, ptr %A3, align 1
  %B8 = shl i64 %L5, %LGV6
  store i64 %B8, ptr @G.5, align 4
  %B1 = xor i256 %div, %arg0
  store i256 %B1, ptr poison, align 4
  store i1 %C13, ptr %G, align 1
  ret i256 %div
}

attributes #0 = { minsize nounwind }
