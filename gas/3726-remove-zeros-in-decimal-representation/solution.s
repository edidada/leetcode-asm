# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3726. Remove Zeros in Decimal Representation
    # long long removeZeros(long long n)
    #
    .bss
b6:
    .zero 64 * 1
    .text
    .globl removeZeros
removeZeros:
    pushq %rbx
    leaq b6(%rip), %rsi
    movq %rdi, %rax
    xorl %ecx, %ecx
    movq $10, %r8
.LremoveZerosloop:
    xorl %edx, %edx
    divq %r8
    movb %dl, (%rsi,%rcx,1)
    incl %ecx
    testq %rax, %rax
    jnz .LremoveZerosloop
    xorq %r9, %r9
    decl %ecx
.LremoveZeroscomp:
    testl %ecx, %ecx
    js .LremoveZerosdone
    movzbl (%rsi,%rcx,1), %edx
    decl %ecx
    testl %edx, %edx
    jz .LremoveZeroscomp
    imulq $10, %r9, %r9
    addq %rdx, %r9
    jmp .LremoveZeroscomp
.LremoveZerosdone:
    movq %r9, %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

