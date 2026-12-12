# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2215. Find the Difference of Two Arrays
    # int **findDifference(int *nums1, int nums1Size, int *nums2, int nums2Size,
    #                      int *returnSize, int **returnColumnSizes)
    # 分别求"只出现在自己数组里"的不同值，各自去重后作为两行返回。
    #
    # System V AMD64 ABI:
    #   rdi = nums1, esi = n1, rdx = nums2, ecx = n2, r8 = returnSize, r9 = returnColumnSizes
    .bss
    .balign 8
fd_row0:
    .zero 10005 * 4
fd_row1:
    .zero 10005 * 4
fd_ptrs:
    .zero 2 * 8
fd_cols:
    .zero 2 * 4
    .text
    .globl findDifference
findDifference:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums1
    movl %esi, %r13d  # n1
    movq %rdx, %r14  # nums2
    movl %ecx, %r15d  # n2
    movq %r8, %rbp  # returnSize
    movq %r9, %rbx  # returnColumnSizes
    leaq fd_row0(%rip), %rdi
    xorl %r8d, %r8d  # 第一行长度
    xorl %ecx, %ecx
.LfindDifferenceone:
    cmpl %r13d, %ecx
    jge .LfindDifferencetwoinit
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    xorl %r9d, %r9d
.LfindDifferenceone_dup:
    cmpl %r8d, %r9d
    jge .LfindDifferenceone_in2
    movslq %r9d, %rax
    cmpl (%rdi,%rax,4), %edx
    je .LfindDifferenceone_next
    incl %r9d
    jmp .LfindDifferenceone_dup
.LfindDifferenceone_in2:
    xorl %r9d, %r9d
.LfindDifferenceone_in2loop:
    cmpl %r15d, %r9d
    jge .LfindDifferenceone_add
    movslq %r9d, %rax
    cmpl (%r14,%rax,4), %edx
    je .LfindDifferenceone_next
    incl %r9d
    jmp .LfindDifferenceone_in2loop
.LfindDifferenceone_add:
    movslq %r8d, %rax
    movl %edx, (%rdi,%rax,4)
    incl %r8d
.LfindDifferenceone_next:
    incl %ecx
    jmp .LfindDifferenceone
.LfindDifferencetwoinit:
    leaq fd_row1(%rip), %rsi
    xorl %r9d, %r9d  # 第二行长度
    xorl %ecx, %ecx
.LfindDifferencetwo:
    cmpl %r15d, %ecx
    jge .LfindDifferencedone
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edx
    xorl %r10d, %r10d
.LfindDifferencetwo_dup:
    cmpl %r9d, %r10d
    jge .LfindDifferencetwo_in1
    movslq %r10d, %rax
    cmpl (%rsi,%rax,4), %edx
    je .LfindDifferencetwo_next
    incl %r10d
    jmp .LfindDifferencetwo_dup
.LfindDifferencetwo_in1:
    xorl %r10d, %r10d
.LfindDifferencetwo_in1loop:
    cmpl %r13d, %r10d
    jge .LfindDifferencetwo_add
    movslq %r10d, %rax
    cmpl (%r12,%rax,4), %edx
    je .LfindDifferencetwo_next
    incl %r10d
    jmp .LfindDifferencetwo_in1loop
.LfindDifferencetwo_add:
    movslq %r9d, %rax
    movl %edx, (%rsi,%rax,4)
    incl %r9d
.LfindDifferencetwo_next:
    incl %ecx
    jmp .LfindDifferencetwo
.LfindDifferencedone:
    leaq fd_ptrs(%rip), %rax
    movq %rdi, (%rax)
    movq %rsi, 8(%rax)
    leaq fd_cols(%rip), %r10
    movl %r8d, (%r10)
    movl %r9d, 4(%r10)
    movl $2, (%rbp)
    movq %r10, (%rbx)
    leaq fd_ptrs(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

