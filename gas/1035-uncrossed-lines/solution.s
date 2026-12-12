# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1035. Uncrossed Lines
    # int maxUncrossedLines(int* nums1, int nums1Size, int* nums2, int nums2Size)
    #
    # 连线不交叉 = 最长公共子序列，用滚动数组做 LCS DP。
    .bss
    .balign 4
uc_prev:
    .zero 1024 * 4
uc_cur:
    .zero 1024 * 4
    .text
    .globl maxUncrossedLines
maxUncrossedLines:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %rbp
    movl %ecx, %r13d
    leaq uc_prev(%rip), %r14
    leaq uc_cur(%rip), %r15
    xorl %eax, %eax
    xorl %ecx, %ecx
.LmaxUncrossedLinescp:
    cmpl %r13d, %ecx
    jg .LmaxUncrossedLinescpd
    movl %eax, (%r14,%rcx,4)
    incl %ecx
    jmp .LmaxUncrossedLinescp
.LmaxUncrossedLinescpd:
    movl $1, %r8d
.LmaxUncrossedLinesi:
    cmpl %r12d, %r8d
    jg .LmaxUncrossedLinesid
    movl $0, (%r15)
    movslq %r8d, %rax
    movl -4(%rbx,%rax,4), %r9d
    movl $1, %r10d
.LmaxUncrossedLinesj:
    cmpl %r13d, %r10d
    jg .LmaxUncrossedLinesjd
    movslq %r10d, %rcx
    movl -4(%rbp,%rcx,4), %edx
    cmpl %edx, %r9d
    jne .LmaxUncrossedLinesne
    movl -4(%r14,%rcx,4), %eax
    incl %eax
    jmp .LmaxUncrossedLinesst
.LmaxUncrossedLinesne:
    movl (%r14,%rcx,4), %eax
    movl -4(%r15,%rcx,4), %edx
    cmpl %eax, %edx
    jle .LmaxUncrossedLinesst
    movl %edx, %eax
.LmaxUncrossedLinesst:
    movl %eax, (%r15,%rcx,4)
    incl %r10d
    jmp .LmaxUncrossedLinesj
.LmaxUncrossedLinesjd:
    xchgq %r15, %r14
    incl %r8d
    jmp .LmaxUncrossedLinesi
.LmaxUncrossedLinesid:
    movslq %r13d, %rcx
    movl (%r14,%rcx,4), %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

