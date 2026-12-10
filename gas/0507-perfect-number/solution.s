# LeetCode 507. Perfect Number
# bool checkPerfectNumber(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = num, 返回值 al
# 枚举到 sqrt(num)，累加所有真因子

    .text
    .globl  checkPerfectNumber
    .type   checkPerfectNumber, @function
checkPerfectNumber:
    cmpl    $1, %edi
    jle     .Lcpn_false
    movl    %edi, %r8d              # num
    movl    $1, %r10d               # 因子和
    movl    $2, %ecx                # 当前因子
.Lcpn_loop:
    movl    %ecx, %r9d
    imull   %ecx, %r9d              # d*d
    cmpl    %r8d, %r9d
    jg      .Lcpn_check
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lcpn_next
    addl    %ecx, %r10d
    cmpl    %ecx, %eax
    je      .Lcpn_next              # 完全平方数只加一次
    addl    %eax, %r10d
.Lcpn_next:
    incl    %ecx
    jmp     .Lcpn_loop
.Lcpn_check:
    cmpl    %r8d, %r10d
    sete    %al
    movzbl  %al, %eax
    ret
.Lcpn_false:
    xorl    %eax, %eax
    ret
    .size   checkPerfectNumber, .-checkPerfectNumber

    .section .note.GNU-stack,"",@progbits