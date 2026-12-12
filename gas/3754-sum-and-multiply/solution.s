# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3754. Sum and Multiply
    # long long sumAndMultiply(int n)
    #
    .bss
dd4:
    .zero 32 * 1
    .text
    .globl sumAndMultiply
sumAndMultiply:
    pushq %rbx
    leaq dd4(%rip), %rsi
    movl %edi, %eax
    movl $10, %r8d
    xorl %ecx, %ecx
.LsumAndMultiplydv:
    xorl %edx, %edx
    divl %r8d
    movb %dl, (%rsi,%rcx,1)
    incl %ecx
    testl %eax, %eax
    jnz .LsumAndMultiplydv
    xorq %r9, %r9
    xorl %r10d, %r10d
    decl %ecx
.LsumAndMultiplycp:
    testl %ecx, %ecx
    js .LsumAndMultiplyd
    movzbl (%rsi,%rcx,1), %edx
    decl %ecx
    testl %edx, %edx
    jz .LsumAndMultiplycp
    imulq $10, %r9, %r9
    addq %rdx, %r9
    addl %edx, %r10d
    jmp .LsumAndMultiplycp
.LsumAndMultiplyd:
    movq %r9, %rax
    imulq %r10, %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

