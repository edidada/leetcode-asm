# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4043. Count Rotations With Exactly K Equal Adjacent Pairs
    # int countRotations(char *s, int k)
    # 设环上相邻相等对总数为 T。旋转 r 后丢掉的是"起点为 (r+n-1) mod n"的那一对，
    # 因此该旋转的得分 = T - eq[(r+n-1) mod n]，统计等于 k 的旋转个数。
    #
    # System V AMD64 ABI: rdi = s, esi = k
    .bss
    .balign 8
cr_eq:
    .zero 100005 * 1
    .text
    .globl countRotations
countRotations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    movl %esi, %r13d  # k
    xorl %ecx, %ecx
.LcountRotationslen:
    cmpb $0, (%r12,%rcx,1)
    je .LcountRotationseqinit
    incl %ecx
    jmp .LcountRotationslen
.LcountRotationseqinit:
    movl %ecx, %r14d  # n
    testl %r14d, %r14d
    jz .LcountRotationszero
    leaq cr_eq(%rip), %r15
    xorl %r8d, %r8d  # T
    xorl %ecx, %ecx
.LcountRotationsmark:
    cmpl %r14d, %ecx
    jge .LcountRotationscountinit
    leal 1(%rcx), %eax
    cmpl %r14d, %eax
    jl .LcountRotationsnextok
    xorl %eax, %eax  # 回绕到 0
.LcountRotationsnextok:
    movslq %ecx, %r9
    movzbl (%r12,%r9,1), %ebx
    movslq %eax, %r10
    cmpb (%r12,%r10,1), %bl
    jne .LcountRotationsnoeq
    movb $1, (%r15,%r9,1)
    incl %r8d
    jmp .LcountRotationsmarknext
.LcountRotationsnoeq:
    movb $0, (%r15,%r9,1)
.LcountRotationsmarknext:
    incl %ecx
    jmp .LcountRotationsmark
.LcountRotationscountinit:
    xorl %r9d, %r9d  # 旋转个数
    xorl %ecx, %ecx
.LcountRotationsrloop:
    cmpl %r14d, %ecx
    jge .LcountRotationsdone
    leal 1(%rcx), %eax
    xorl %edx, %edx
    divl %r14d  # edx = (r + 1) mod n
    # 需要 (r + n - 1) mod n，等价于 (r - 1) mod n
    movl %ecx, %eax
    addl %r14d, %eax
    decl %eax
    xorl %edx, %edx
    divl %r14d
    movslq %edx, %r10
    movzbl (%r15,%r10,1), %r11d
    movl %r8d, %eax
    subl %r11d, %eax
    cmpl %r13d, %eax
    jne .LcountRotationsrnext
    incl %r9d
.LcountRotationsrnext:
    incl %ecx
    jmp .LcountRotationsrloop
.LcountRotationsdone:
    movl %r9d, %eax
    jmp .LcountRotationsret
.LcountRotationszero:
    xorl %eax, %eax
.LcountRotationsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

