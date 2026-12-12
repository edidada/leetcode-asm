# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1200. Minimum Absolute Difference
    # int **minimumAbsDifference(int *arr, int arrSize, int *returnSize, int **returnColumnSizes)
    # 升序排序后最小差一定出现在相邻元素之间，再收集所有等于该差值的相邻对。
    #
    # System V AMD64 ABI: rdi = arr, esi = n, rdx = returnSize, rcx = returnColumnSizes
    .bss
    .balign 8
md_data:
    .zero 10000 * 4
md_cols:
    .zero 5000 * 4
md_ptrs:
    .zero 5000 * 8
    .text
    .globl minimumAbsDifference
minimumAbsDifference:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # arr
    movl %esi, %r13d  # n
    movq %rdx, %r14  # returnSize
    movq %rcx, %r15  # returnColumnSizes
    # 插入排序（升序）
    movl $1, %ecx
.LminimumAbsDifferenceouter:
    cmpl %r13d, %ecx
    jge .LminimumAbsDifferencemindiff
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    movl %ecx, %r8d
.LminimumAbsDifferenceshift:
    testl %r8d, %r8d
    jz .LminimumAbsDifferenceplace
    movl %r8d, %eax
    decl %eax
    movslq %eax, %r9
    movl (%r12,%r9,4), %r10d
    cmpl %edx, %r10d
    jle .LminimumAbsDifferenceplace
    movslq %r8d, %r9
    movl %r10d, (%r12,%r9,4)
    decl %r8d
    jmp .LminimumAbsDifferenceshift
.LminimumAbsDifferenceplace:
    movslq %r8d, %r9
    movl %edx, (%r12,%r9,4)
    incl %ecx
    jmp .LminimumAbsDifferenceouter
.LminimumAbsDifferencemindiff:
    movl $2147483647, %ebx  # 最小差值
    movl $1, %ecx
.LminimumAbsDifferenceminloop:
    cmpl %r13d, %ecx
    jge .LminimumAbsDifferencebuild
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    decl %eax
    cdqe 
    subl (%r12,%rax,4), %edx
    cmpl %ebx, %edx
    jge .LminimumAbsDifferenceminnext
    movl %edx, %ebx
.LminimumAbsDifferenceminnext:
    incl %ecx
    jmp .LminimumAbsDifferenceminloop
.LminimumAbsDifferencebuild:
    leaq md_data(%rip), %r8
    leaq md_ptrs(%rip), %r9
    leaq md_cols(%rip), %r10
    xorl %r11d, %r11d  # 结果个数
    movl $1, %ecx
.LminimumAbsDifferencecollect:
    cmpl %r13d, %ecx
    jge .LminimumAbsDifferencedone
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx  # 当前值
    decl %eax
    cdqe 
    movl (%r12,%rax,4), %ebp  # 前一个值
    movl %edx, %esi
    subl %ebp, %esi
    cmpl %ebx, %esi
    jne .LminimumAbsDifferencecolnext
    movslq %r11d, %rax
    leaq (%r8,%rax,8), %rsi
    movl %ebp, (%rsi)
    movl %edx, 4(%rsi)
    movq %rsi, (%r9,%rax,8)
    movl $2, (%r10,%rax,4)
    incl %r11d
.LminimumAbsDifferencecolnext:
    incl %ecx
    jmp .LminimumAbsDifferencecollect
.LminimumAbsDifferencedone:
    movl %r11d, (%r14)
    movq %r10, (%r15)
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

