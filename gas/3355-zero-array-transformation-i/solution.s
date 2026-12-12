# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3355. Zero Array Transformation I
    # bool isZeroArray(int *nums, int numsSize, int **queries,
    #                  int queriesSize, int *queriesColSize)
    # 每个查询 [l, r] 可以把它覆盖的任意下标减 1。因此只需统计每个下标被多少个
    # 查询覆盖；覆盖次数 >= nums[i] 即可把 nums[i] 减到 0。差分数组实现。
    #
    # System V AMD64 ABI: rdi = nums, esi = n, rdx = queries, ecx = m
    .bss
    .balign 4
za_diff:
    .zero 100005 * 4
    .text
    .globl isZeroArray
isZeroArray:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rdx, %r14  # queries
    movl %ecx, %r15d  # queriesSize
    leaq za_diff(%rip), %rbx
    # 清空差分数组 0..n
    movq %rbx, %rdi
    xorl %eax, %eax
    leal 1(%r13), %ecx
    rep stosl
    xorl %r8d, %r8d
.LisZeroArrayq_loop:
    cmpl %r15d, %r8d
    jge .LisZeroArrayq_done
    movq (%r14,%r8,8), %rax
    movl (%rax), %ecx
    movl 4(%rax), %edx
    incl (%rbx,%rcx,4)
    incl %edx
    decl (%rbx,%rdx,4)
    incl %r8d
    jmp .LisZeroArrayq_loop
.LisZeroArrayq_done:
    xorl %ecx, %ecx  # 当前覆盖次数
    xorl %edx, %edx  # i
.LisZeroArraycheck:
    cmpl %r13d, %edx
    jge .LisZeroArrayok
    addl (%rbx,%rdx,4), %ecx
    cmpl (%r12,%rdx,4), %ecx
    jl .LisZeroArrayfail
    incl %edx
    jmp .LisZeroArraycheck
.LisZeroArrayok:
    movl $1, %eax
    jmp .LisZeroArrayret
.LisZeroArrayfail:
    xorl %eax, %eax
.LisZeroArrayret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

