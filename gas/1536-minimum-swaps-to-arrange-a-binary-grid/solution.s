# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1536. Minimum Swaps to Arrange a Binary Grid
    # int minSwaps(int** grid, int gridSize, int* gridColSize)
    #
    # 统计每行末尾连续 0 的个数，从上到下贪心把最近的合格行冒泡上来。
    .bss
tz36:
    .zero 205 * 4
    .text
    .globl minSwaps
minSwaps:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d
    leaq tz36(%rip), %r14
    xorl %ecx, %ecx
.LminSwapsr:
    cmpl %r12d, %ecx
    jge .LminSwapsrd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    xorl %r8d, %r8d  # 末尾 0 个数
    movl %r13d, %r9d
    decl %r9d
.LminSwapsz:
    testl %r9d, %r9d
    js .LminSwapszd
    movslq %r9d, %rax
    cmpl $0, (%rdx,%rax,4)
    jne .LminSwapszd
    incl %r8d
    decl %r9d
    jmp .LminSwapsz
.LminSwapszd:
    movslq %ecx, %rax
    movl %r8d, (%r14,%rax,4)
    incl %ecx
    jmp .LminSwapsr
.LminSwapsrd:
    xorl %r15d, %r15d  # 交换次数
    xorl %ecx, %ecx  # 目标行
.LminSwapsli:
    cmpl %r12d, %ecx
    jge .LminSwapslid
    movl %r12d, %eax
    decl %eax
    subl %ecx, %eax  # 需要的最少末尾 0
    movl %ecx, %r8d
.LminSwapsf:
    cmpl %r12d, %r8d
    jge .LminSwapsfail
    movslq %r8d, %rdx
    movl (%r14,%rdx,4), %edx
    cmpl %eax, %edx
    jge .LminSwapsfnd
    incl %r8d
    jmp .LminSwapsf
.LminSwapsfnd:
    movl %r8d, %eax
    subl %ecx, %eax  # 需要上移的距离
    addl %eax, %r15d
.LminSwapsmv:
    cmpl %ecx, %r8d
    jle .LminSwapsmn
    movslq %r8d, %rax
    movl (%r14,%rax,4), %r9d  # tz[j]
    movl %r8d, %edx
    decl %edx
    movslq %edx, %rdx
    movl (%r14,%rdx,4), %r10d  # tz[j-1]
    movl %r10d, (%r14,%rax,4)
    movl %r9d, (%r14,%rdx,4)
    decl %r8d
    jmp .LminSwapsmv
.LminSwapsmn:
    incl %ecx
    jmp .LminSwapsli
.LminSwapsfail:
    movl $-1, %eax
    jmp .LminSwapsret
.LminSwapslid:
    movl %r15d, %eax
.LminSwapsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

