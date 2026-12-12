# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2570. Merge Two 2D Arrays by Summing Values
    # int **mergeArrays(int **nums1, int nums1Size, int *nums1ColSize,
    #                   int **nums2, int nums2Size, int *nums2ColSize,
    #                   int *returnSize, int **returnColumnSizes)
    # 两个数组都按 id 升序，直接双指针归并：id 小的先输出，相等则值相加。
    #
    # System V AMD64 ABI: rdi = nums1, esi = n1, rdx = col1, rcx = nums2, r8d = n2, r9 = col2,
    #                     [rsp+8] = returnSize, [rsp+16] = returnColumnSizes
    .equ RMAX, 2000
    .bss
    .balign 16
mg_rows:
    .zero RMAX*2 * 4
mg_ptrs:
    .zero 2000 * 8
mg_cols:
    .zero 2000 * 4
    .text
    .globl mergeArrays
mergeArrays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums1
    movl %esi, %r13d  # n1
    movq %rcx, %r14  # nums2
    movl %r8d, %r15d  # n2
    movq 56(%rsp), %rbx  # returnSize
    movq 64(%rsp), %rbp  # returnColumnSizes
    xorl %r8d, %r8d  # i
    xorl %r9d, %r9d  # j
    xorl %r10d, %r10d  # 输出个数
.LmergeArraysmerge:
    cmpl %r13d, %r8d
    jge .LmergeArraystail2
    cmpl %r15d, %r9d
    jge .LmergeArraystail1
    movslq %r8d, %rax
    movq (%r12,%rax,8), %rdi  # nums1[i]
    movslq %r9d, %rax
    movq (%r14,%rax,8), %rsi  # nums2[j]
    movl (%rdi), %eax  # id1
    movl (%rsi), %ecx  # id2
    cmpl %ecx, %eax
    jl .LmergeArrayst1
    jg .LmergeArrayst2
    movl 4(%rdi), %r11d
    addl 4(%rsi), %r11d
    incl %r8d
    incl %r9d
    jmp .LmergeArraysemit
.LmergeArrayst1:
    movl 4(%rdi), %r11d
    incl %r8d
    jmp .LmergeArraysemit
.LmergeArrayst2:
    movl %ecx, %eax
    movl 4(%rsi), %r11d
    incl %r9d
    jmp .LmergeArraysemit
.LmergeArraystail1:
    cmpl %r13d, %r8d
    jge .LmergeArraysdone
    movslq %r8d, %rax
    movq (%r12,%rax,8), %rdi
    movl (%rdi), %eax
    movl 4(%rdi), %r11d
    incl %r8d
    jmp .LmergeArraysemit
.LmergeArraystail2:
    cmpl %r15d, %r9d
    jge .LmergeArraysdone
    movslq %r9d, %rax
    movq (%r14,%rax,8), %rsi
    movl (%rsi), %eax
    movl 4(%rsi), %r11d
    incl %r9d
.LmergeArraysemit:
    leaq mg_rows(%rip), %rdi
    movslq %r10d, %rdx
    shlq $3, %rdx
    addq %rdx, %rdi
    movl %eax, (%rdi)
    movl %r11d, 4(%rdi)
    leaq mg_ptrs(%rip), %rdx
    movslq %r10d, %rsi
    movq %rdi, (%rdx,%rsi,8)
    leaq mg_cols(%rip), %rdx
    movl $2, (%rdx,%rsi,4)
    incl %r10d
    jmp .LmergeArraysmerge
.LmergeArraysdone:
    movl %r10d, (%rbx)
    leaq mg_cols(%rip), %rax
    movq %rax, (%rbp)
    leaq mg_ptrs(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

