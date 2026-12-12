# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3782. Last Remaining Integer After Alternating Deletion Operations
    # long long lastInteger(long long n)
    # 用首项、步长、长度模拟：从右删且长度为偶数时首项前进一格，从左删时首项不变，长度每次减半。
    #
    # System V AMD64 ABI
    .text
    .globl lastInteger
lastInteger:
    movq $1, %rax
    movq $1, %r8
    xorl %r9d, %r9d
    movq %rdi, %r10
.LlastIntegerloop:
    cmpq $1, %r10
    jle .LlastIntegerdone
    testl %r9d, %r9d
    jz .LlastIntegeradvance
    testq $1, %r10
    jnz .LlastIntegeradvance
    addq %r8, %rax
.LlastIntegeradvance:
    shlq $1, %r8
    movq %r10, %rcx
    incq %rcx
    shrq $1, %rcx
    movq %rcx, %r10
    xorl $1, %r9d
    jmp .LlastIntegerloop
.LlastIntegerdone:
    ret
    .section .note.GNU-stack,"",@progbits

