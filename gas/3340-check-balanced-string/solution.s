# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3340. Check Balanced String
    # bool isBalanced(char *num)
    # 分别累加偶数下标与奇数下标的数字，比较两者是否相等。
    #
    # System V AMD64 ABI: rdi = num, 返回值 al
    .text
    .globl isBalanced
isBalanced:
    xorl %eax, %eax  # 偶数下标数字和
    xorl %edx, %edx  # 奇数下标数字和
    xorl %ecx, %ecx  # 下标
.LisBalancedloop:
    movb (%rdi,%rcx,1), %r8b
    testb %r8b, %r8b
    je .LisBalanceddone
    subb $48, %r8b
    movzbl %r8b, %r9d
    testl $1, %ecx
    jnz .LisBalancedodd
    addl %r9d, %eax
    jmp .LisBalancednext
.LisBalancedodd:
    addl %r9d, %edx
.LisBalancednext:
    incl %ecx
    jmp .LisBalancedloop
.LisBalanceddone:
    cmpl %edx, %eax
    sete %al
    movzbl %al, %eax
    ret
    .section .note.GNU-stack,"",@progbits

