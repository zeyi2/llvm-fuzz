; isel-diff-config: -verify-machineinstrs -mtriple=riscv32-unknown-unknown -O0
; ModuleID = '<stdin>'
source_filename = "<stdin>"

@G = global i1 true
@G.1 = global <4 x i32> splat (i32 2147483647)
@G.2 = global i1 false

declare i32 @skip(i32 noundef, i32 noundef, i32 noundef) #0

declare i32 @used_gpr_arg(i32 noundef, i32 noundef, i32 noundef) #1

declare i32 @used_gpr(i32 noundef, i32 noundef, i32 noundef) #2

define i32 @used_arg(i32 noundef %a, i32 noundef %b, i32 noundef %c, i32 noundef %d) #3 {
entry:
  %mul = mul nsw i32 %b, %a
  %C = icmp slt i32 %mul, -1
  %or = or i32 %mul, %c
  store i1 %C, ptr poison, align 1
  ret i32 %or
}

define i32 @used(i32 noundef %a, i32 noundef %b, i32 noundef %c) #4 {
entry:
  %mul = mul nsw i32 %b, %a
  %or = or i32 %mul, %c
  %C = icmp ugt i32 %mul, 0
  store i1 %C, ptr @G, align 1
  ret i32 %or
}

declare i32 @all_gpr_arg(i32 noundef, i32 noundef, i32 noundef) #5

define i32 @all_gpr(i32 noundef %a, i32 noundef %b, i32 noundef %c) #6 {
entry:
  %I = insertelement <4 x i32> zeroinitializer, i32 %b, i64 4294967296
  %mul = mul nsw i32 %b, %a
  %or = or i32 %mul, %c
  store <4 x i32> %I, ptr @G.1, align 16
  ret i32 %or
}

declare double @skip_float(double noundef, float noundef) #0

define double @used_gpr_arg_float(double noundef %a, float noundef %b) #1 {
entry:
  %conv = fpext float %b to double
  %mul = fmul double %conv, %a
  %C = fcmp ugt double %conv, 4.200000e+01
  store i1 %C, ptr @G.2, align 1
  ret double %mul
}

define double @used_gpr_float(double noundef %a, float noundef %b) #2 {
entry:
  %A = alloca i1, align 1
  store i1 poison, ptr %A, align 1
  %C = fcmp ogt double %a, +qnan
  %conv = fpext float %b to double
  %mul = fmul double %conv, %a
  store i1 %C, ptr %A, align 1
  ret double %mul
}

declare double @all_gpr_arg_float(double noundef, float noundef) #5

declare double @all_gpr_float(double noundef, float noundef) #6

declare double @used_zdinx(double noundef, double noundef, float noundef) #7

declare double @used_arg_zdinx(double noundef, double noundef, float noundef) #8

define void @huge_stack() #2 {
  %LGV = load i1, ptr @G, align 1
  %1 = alloca [10000 x i32], align 4
  br i1 %LGV, label %T, label %F

BB:                                               ; preds = %F
  ret void

T:                                                ; preds = %0
  ret void

F:                                                ; preds = %0
  br label %BB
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
