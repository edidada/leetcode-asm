# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3747. Count Distinct Integers After Removing Zeros
    # long long countDistinct(long long n)
    #
    .bss
dg7:
    .zero 32 * 1
    .text
    .globl countDistinct
countDistinct:
    pushq %rbx
    pushq %r12
    pushq %r13
    leaq dg7(%rip), %rsi
    movq %rdi, %rax
    movq $10, %r8
    xorl %ecx, %ecx
.LcountDistinctdv:
    xorl %edx, %edx
    divq %r8
    movb %dl, (%rsi,%rcx,1)
    incl %ecx
    testq %rax, %rax
    jnz .LcountDistinctdv
    movl %ecx, %r12d
    xorq %r13, %r13
    movq $1, %rax
    movl $1, %ecx
.LcountDistinctpw:
    cmpl %r12d, %ecx
    jge .LcountDistinctpwd
    imulq $9, %rax, %rax
    addq %rax, %r13
    incl %ecx
    jmp .LcountDistinctpw
.LcountDistinctpwd:
    xorl %ecx, %ecx
.LcountDistinctpos:
    cmpl %r12d, %ecx
    jge .LcountDistinctod
    movl %r12d, %eax
    decl %eax
    subl %ecx, %eax
    movslq %eax, %rdx
    movzbl (%rsi,%rdx,1), %ebx
    movl %ebx, %edx
    decl %edx
    testl %edx, %edx
    jle .LcountDistinctno
    movslq %edx, %rdx
    movq $1, %r8
    movl %eax, %r9d
.LcountDistinctpw2:
    testl %r9d, %r9d
    jz .LcountDistinctpw2d
    imulq $9, %r8, %r8
    decl %r9d
    jmp .LcountDistinctpw2
.LcountDistinctpw2d:
    imulq %r8, %rdx
    addq %rdx, %r13
.LcountDistinctno:
    testl %ebx, %ebx
    jz .LcountDistinctfin
    incl %ecx
    jmp .LcountDistinctpos
.LcountDistinctod:
    incq %r13
.LcountDistinctfin:
    movq %r13, %rax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

