# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2961. Double Modular Exponentiation
    # int* getGoodIndices(int** variables, int variablesSize, int* variablesColSize, int target, int* returnSize)
    #
    .bss
    .balign 4
gg9:
    .zero 1024 * 4
ggn9:
    .zero 1 * 4
ggi9:
    .zero 1 * 4
    .balign 8
ggr9:
    .zero 1 * 8
    .text
    .globl getGoodIndices
getGoodIndices:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %ecx, %r13d
    movq %r8, %r14
    leaq gg9(%rip), %r15
    movl $0, ggn9(%rip)
    movl $0, ggi9(%rip)
.LgetGoodIndicesl:
    movl ggi9(%rip), %eax
    cmpl %r12d, %eax
    jge .LgetGoodIndicesld
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rdx
    movq %rdx, ggr9(%rip)
    movslq (%rdx), %rdi
    movslq 4(%rdx), %rsi
    movq $10, %rdx
    call pm9
    movq %rax, %rdi
    movq ggr9(%rip), %rdx
    movslq 8(%rdx), %rsi
    movslq 12(%rdx), %rdx
    call pm9
    movslq %r13d, %rdx
    cmpq %rdx, %rax
    jne .LgetGoodIndicesnx
    movl ggn9(%rip), %eax
    movslq %eax, %rax
    movl ggi9(%rip), %edx
    movl %edx, (%r15,%rax,4)
    incl ggn9(%rip)
.LgetGoodIndicesnx:
    incl ggi9(%rip)
    jmp .LgetGoodIndicesl
.LgetGoodIndicesld:
    movl ggn9(%rip), %eax
    movl %eax, (%r14)
    movq %r15, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---- pm9: rax = base^exp mod mod，rdi=base, rsi=exp, rdx=mod ----
pm9:
    movq %rdx, %r10
    movq %rsi, %r9
    movq %rdi, %rax
    xorl %edx, %edx
    divq %r10
    movq %rdx, %r11
    movq $1, %rax
.Lpm9lp:
    testq %r9, %r9
    jz .Lpm9done
    testq $1, %r9
    jz .Lpm9sq
    imulq %r11, %rax
    xorl %edx, %edx
    divq %r10
    movq %rdx, %rax
.Lpm9sq:
    imulq %r11, %r11
    movq %rax, %r8
    movq %r11, %rax
    xorl %edx, %edx
    divq %r10
    movq %rdx, %r11
    movq %r8, %rax
    shrq $1, %r9
    jmp .Lpm9lp
.Lpm9done:
    xorl %edx, %edx
    divq %r10
    movq %rdx, %rax
    ret
    .section .note.GNU-stack,"",@progbits

