# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3356. Zero Array Transformation II
    # int minZeroArray(int *nums, int numsSize, int **queries,
    #                  int queriesSize, int *queriesColSize)
    # 前 k 个查询是否足够具有单调性，因此二分答案 k。
    # 判定函数用差分数组统计覆盖次数，与 nums 比较。
    #
    # System V AMD64 ABI: rdi = nums, esi = n, rdx = queries,
    #                     ecx = queriesSize, r8 = queriesColSize
    .bss
    .balign 4
zq_diff:
    .zero 100005 * 4
    .text
    .globl minZeroArray
minZeroArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rdx, %r14  # queries
    movl %ecx, %r15d  # queriesSize
    leaq zq_diff(%rip), %rbx
    # 先判断所有查询是否足够
    movq %r12, %rdi
    movl %r13d, %esi
    movq %r14, %rdx
    movl %r15d, %ecx
    movq %rbx, %r8
    call zq_check
    testl %eax, %eax
    jz .LminZeroArraynegative
    # 二分最小的可行 k
    xorl %ebp, %ebp  # lo = 0
    movl %r15d, (%rsp)  # hi = queriesSize
.LminZeroArraybsearch:
    cmpl (%rsp), %ebp
    jge .LminZeroArraybsearch_done
    movl %ebp, %eax
    addl (%rsp), %eax
    shrl $1, %eax
    movl %eax, 4(%rsp)  # mid
    movq %r12, %rdi
    movl %r13d, %esi
    movq %r14, %rdx
    movl %eax, %ecx
    movq %rbx, %r8
    call zq_check
    testl %eax, %eax
    jz .LminZeroArraygo_right
    movl 4(%rsp), %eax
    movl %eax, (%rsp)
    jmp .LminZeroArraybsearch
.LminZeroArraygo_right:
    movl 4(%rsp), %eax
    incl %eax
    movl %eax, %ebp
    jmp .LminZeroArraybsearch
.LminZeroArraybsearch_done:
    movl %ebp, %eax
    jmp .LminZeroArrayret
.LminZeroArraynegative:
    movl $-1, %eax
.LminZeroArrayret:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # bool zq_check(int *nums, int n, int **queries, int k, int *diff)
    # rdi = nums, esi = n, rdx = queries, ecx = k, r8 = diff
zq_check:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    movq %rdx, %r14
    movl %ecx, %r15d
    movq %r8, %rbx
    # 清空差分数组 0..n
    movq %rbx, %rdi
    xorl %eax, %eax
    leal 1(%r13), %ecx
    rep stosl
    xorl %r8d, %r8d
.Lzq_checkq_loop:
    cmpl %r15d, %r8d
    jge .Lzq_checkq_done
    movq (%r14,%r8,8), %rax
    movl (%rax), %ecx
    movl 4(%rax), %edx
    incl (%rbx,%rcx,4)
    incl %edx
    decl (%rbx,%rdx,4)
    incl %r8d
    jmp .Lzq_checkq_loop
.Lzq_checkq_done:
    xorl %ecx, %ecx
    xorl %edx, %edx
.Lzq_checkcheck:
    cmpl %r13d, %edx
    jge .Lzq_checkok
    addl (%rbx,%rdx,4), %ecx
    cmpl (%r12,%rdx,4), %ecx
    jl .Lzq_checkfail
    incl %edx
    jmp .Lzq_checkcheck
.Lzq_checkok:
    movl $1, %eax
    jmp .Lzq_checkret
.Lzq_checkfail:
    xorl %eax, %eax
.Lzq_checkret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

