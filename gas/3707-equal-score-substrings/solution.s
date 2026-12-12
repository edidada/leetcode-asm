# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3707. Equal Score Substrings
    # bool scoreBalance(char *s)
    # 先求总分，再从左累加，检查是否存在前缀分数等于总分的一半。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl scoreBalance
scoreBalance:
    xorl %r8d, %r8d  # 总分
    movq %rdi, %rsi
.LscoreBalancesumall:
    movzbl (%rsi), %eax
    testl %eax, %eax
    jz .LscoreBalanceprefix
    subl $96, %eax  # 'a' = 1
    addl %eax, %r8d
    incq %rsi
    jmp .LscoreBalancesumall
.LscoreBalanceprefix:
    xorl %ecx, %ecx  # 前缀分数
    movq %rdi, %rsi
    movl %r8d, %edx
    shrl $1, %edx  # 总分一半
.LscoreBalanceloop:
    movzbl (%rsi), %eax
    testl %eax, %eax
    jz .LscoreBalancefalse
    subl $96, %eax
    addl %eax, %ecx
    incq %rsi
    movzbl (%rsi), %r9d  # 右半必须非空
    testl %r9d, %r9d
    jz .LscoreBalancefalse
    cmpl %edx, %ecx
    je .LscoreBalancetrue
    jmp .LscoreBalanceloop
.LscoreBalancetrue:
    movl $1, %eax
    ret
.LscoreBalancefalse:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

