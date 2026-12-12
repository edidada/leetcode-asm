# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1040. Moving Stones Until Consecutive II
    # int* numMovesStonesII(int* stones, int stonesSize, int* returnSize)
    #
    # 排序后：
    #   max = max(a[n-1]-a[1], a[n-2]-a[0]) - (n-2)
    #   min = n - (窗口内最多石子数)，窗口指跨度 < n 的连续区间；
    #         若窗口里有 n-1 颗且它们已经连续，则需要 2 步（不能一步挪进去）。
    .bss
    .balign 4
ms2_st:
    .zero 1024 * 4
    .text
    .globl numMovesStonesII
numMovesStonesII:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movl %esi, %r12d
    movq %rdx, (%rsp)
    leaq ms2_st(%rip), %r10
    xorl %ecx, %ecx
.LnumMovesStonesIIcp:
    cmpl %r12d, %ecx
    jge .LnumMovesStonesIIcpd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%r10,%rax,4)
    incl %ecx
    jmp .LnumMovesStonesIIcp
.LnumMovesStonesIIcpd:
    movl $1, %r8d
.LnumMovesStonesIIs:
    cmpl %r12d, %r8d
    jge .LnumMovesStonesIIsd
    movslq %r8d, %rax
    movl (%r10,%rax,4), %r9d
    movl %r8d, %ecx
    decl %ecx
.LnumMovesStonesIIsi:
    testl %ecx, %ecx
    js .LnumMovesStonesIIsip
    movslq %ecx, %rax
    movl (%r10,%rax,4), %edx
    cmpl %r9d, %edx
    jle .LnumMovesStonesIIsip
    movl %edx, 4(%r10,%rax,4)
    decl %ecx
    jmp .LnumMovesStonesIIsi
.LnumMovesStonesIIsip:
    incl %ecx
    movslq %ecx, %rcx
    movl %r9d, (%r10,%rcx,4)
    incl %r8d
    jmp .LnumMovesStonesIIs
.LnumMovesStonesIIsd:
    movl %r12d, %r11d
    subl $2, %r11d
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r10,%rax,4), %edx
    movl 4(%r10), %ebp
    subl %ebp, %edx
    movl %r12d, %eax
    subl $2, %eax
    movslq %eax, %rax
    movl (%r10,%rax,4), %r8d
    movl (%r10), %r9d
    subl %r9d, %r8d
    cmpl %edx, %r8d
    jle .LnumMovesStonesIImx2
    movl %r8d, %edx
.LnumMovesStonesIImx2:
    subl %r11d, %edx
    movl %edx, 8(%rsp)
    movl $2000000000, %r15d
    xorl %r13d, %r13d
    xorl %r14d, %r14d
.LnumMovesStonesIImi:
    cmpl %r12d, %r13d
    jge .LnumMovesStonesIImid
.LnumMovesStonesIImj:
    movl %r14d, %eax
    incl %eax
    cmpl %r12d, %eax
    jge .LnumMovesStonesIImjd
    movslq %r14d, %rcx
    movl 4(%r10,%rcx,4), %edx
    movslq %r13d, %rcx
    movl (%r10,%rcx,4), %r8d
    subl %r8d, %edx
    cmpl %r12d, %edx
    jge .LnumMovesStonesIImjd
    incl %r14d
    jmp .LnumMovesStonesIImj
.LnumMovesStonesIImjd:
    movl %r14d, %eax
    subl %r13d, %eax
    incl %eax
    movl %r12d, %r8d
    subl %eax, %r8d
    js .LnumMovesStonesIImn
    cmpl %r12d, %eax
    jne .LnumMovesStonesIImn
    xorl %r8d, %r8d
    jmp .LnumMovesStonesIImn
.LnumMovesStonesIImn:
    cmpl %r15d, %r8d
    jge .LnumMovesStonesIImn2
    movl %r8d, %r15d
.LnumMovesStonesIImn2:
    incl %r13d
    jmp .LnumMovesStonesIImi
.LnumMovesStonesIImid:
    movl $8, %edi
    call malloc@PLT
    movl %r15d, (%rax)
    movl 8(%rsp), %edx
    movl %edx, 4(%rax)
    movq (%rsp), %rcx
    movl $2, (%rcx)
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

