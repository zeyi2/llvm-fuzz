; isel-diff-config: -verify-machineinstrs -mtriple=riscv64-unknown-unknown -mattr=+zfh,+zbb -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global float +qnan
@G.1 = global i1 false
@G.2 = global double +inf
@G.3 = global double 4.200000e+01
@G.4 = global <8 x i8> splat (i8 1)
@G.5 = global i64 -1

declare i32 @skip(i32 noundef, i32 noundef, i32 noundef) #0

declare i32 @used_gpr_arg(i32 noundef, i32 noundef, i32 noundef) #1

declare i32 @used_gpr(i32 noundef, i32 noundef, i32 noundef) #2

declare i32 @used_arg(i32 noundef, i32 noundef, i32 noundef, i32 noundef) #3

define i32 @used(i32 noundef %a, i32 noundef %b, i32 noundef %c) #4 {
entry:
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = icmp ne i1 true, true
  %mul = mul nsw i32 %b, %a
  %or = or i32 %mul, %c
  store i1 %C, ptr %A, align 1
  ret i32 %or
}

declare i32 @all_gpr_arg(i32 noundef, i32 noundef, i32 noundef) #5

define i32 @all_gpr(i32 noundef %a, i32 noundef %b, i32 noundef %c) #6 {
entry:
  %LGV1 = load i64, ptr @G.5, align 4
  %mul = mul nsw i32 %b, %a
  %or = or i32 %mul, %c
  %B = ashr i64 -1, %LGV1
  store i64 %B, ptr poison, align 4
  ret i32 %or
}

define double @skip_float(double noundef %a, float noundef %b) #0 {
entry:
  %LGV1 = load double, ptr @G.2, align 8
  %conv = fpext float %b to double
  %mul = fmul double %conv, %a
  %B = fsub double %a, %LGV1
  store double %B, ptr @G.3, align 8
  ret double %mul
}

declare double @used_gpr_arg_float(double noundef, float noundef) #1

declare double @used_gpr_float(double noundef, float noundef) #2

declare double @all_gpr_arg_float(double noundef, float noundef) #5

define double @all_gpr_float(double noundef %a, float noundef %b) #6 {
entry:
  %LGV1 = load <8 x i8>, ptr @G.4, align 8
  %conv = fpext float %b to double
  %C = icmp uge <8 x i8> splat (i8 1), %LGV1
  %mul = fmul double %conv, %a
  store <8 x i1> %C, ptr poison, align 1
  ret double %mul
}

declare double @used_zdinx(double noundef, double noundef, float noundef) #7

declare double @used_arg_zdinx(double noundef, double noundef, float noundef) #8

define void @huge_stack() #2 {
  %LGV = load float, ptr @G, align 4
  %C = fcmp oge float %LGV, 4.200000e+01
  store i1 %C, ptr @G.1, align 1
  ret void
}

attributes #0 = { "target-cpu"="generic" "target-features"="+m,+f,+d" "zero-call-used-regs"="skip" }
attributes #1 = { "target-cpu"="generic" "target-features"="+m,+f,+d" "zero-call-used-regs"="used-gpr-arg" }
attributes #2 = { "target-cpu"="generic" "target-features"="+m,+f,+d" "zero-call-used-regs"="used-gpr" }
attributes #3 = { "target-cpu"="generic" "target-features"="+m,+f,+d" "zero-call-used-regs"="used-arg" }
attributes #4 = { "target-cpu"="generic" "target-features"="+m,+f,+d" "zero-call-used-regs"="used" }
attributes #5 = { "target-cpu"="generic" "target-features"="+m,+f,+d" "zero-call-used-regs"="all-gpr-arg" }
attributes #6 = { "target-cpu"="generic" "target-features"="+m,+f,+d" "zero-call-used-regs"="all-gpr" }
attributes #7 = { "target-cpu"="generic" "target-features"="+m,+zdinx" "zero-call-used-regs"="used" }
attributes #8 = { "target-cpu"="generic" "target-features"="+m,+zdinx" "zero-call-used-regs"="used-arg" }
