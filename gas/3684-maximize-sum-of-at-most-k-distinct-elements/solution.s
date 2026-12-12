# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3684. Maximize Sum of At Most K Distinct Elements
    # int *maxKDistinct(int *nums, int numsSize, int k, int *returnSize)
    # 去重 -> 降序排序 -> 取前 min(k, 去重个数) 个。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize
    .bss
    .balign 4
distinct_buf:
    .zero 105 * 4
    .text
    .globl maxKDistinct
maxKDistinct:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movq %rcx, %r15  # returnSize
    leaq distinct_buf(%rip), %rbx
    xorl %ecx, %ecx  # i
    xorl %r10d, %r10d  # 去重后个数
.LmaxKDistinctscan:
    cmpl %r13d, %ecx
    jge .LmaxKDistinctsort
    movl (%r12,%rcx,4), %eax
    xorl %edx, %edx
    jmp .LmaxKDistinctfind
.LmaxKDistinctfind:
    cmpl %r10d, %edx
    jge .LmaxKDistinctadd
    cmpl (%rbx,%rdx,4), %eax
    je .LmaxKDistinctnext
    incl %edx
    jmp .LmaxKDistinctfind
.LmaxKDistinctadd:
    movl %eax, (%rbx,%r10,4)
    incl %r10d
.LmaxKDistinctnext:
    incl %ecx
    jmp .LmaxKDistinctscan
.LmaxKDistinctsort:
    xorl %ecx, %ecx
.LmaxKDistinctouter:
    leal 1(%rcx), %edx
.LmaxKDistinctinner:
    cmpl %r10d, %edx
    jge .LmaxKDistinctnext_i
    movl (%rbx,%rcx,4), %eax
    movl (%rbx,%rdx,4), %esi
    cmpl %eax, %esi
    jle .LmaxKDistinctskip
    movl %esi, (%rbx,%rcx,4)
    movl %eax, (%rbx,%rdx,4)
.LmaxKDistinctskip:
    incl %edx
    jmp .LmaxKDistinctinner
.LmaxKDistinctnext_i:
    incl %ecx
    cmpl %r10d, %ecx
    jl .LmaxKDistinctouter
    movl %r14d, %eax
    cmpl %r10d, %eax
    jle .LmaxKDistincthave
    movl %r10d, %eax
.LmaxKDistincthave:
    testl %eax, %eax
    js .LmaxKDistinctzero
    movl %eax, (%r15)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.LmaxKDistinctzero:
    movl $0, (%r15)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

