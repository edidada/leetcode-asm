# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3668. Restore Finishing Order
    # int *recoverOrder(int *order, int orderSize, int *friends, int friendsSize, int *returnSize)
    # 按完赛顺序遍历 order，凡是出现在 friends 里的 ID 依次收集。
    #
    # System V AMD64 ABI: rdi = order, esi = orderSize, rdx = friends, ecx = friendsSize, r8 = returnSize
    .bss
    .balign 4
order_buf:
    .zero 102 * 4
    .text
    .globl recoverOrder
recoverOrder:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # order
    movl %esi, %r13d  # orderSize
    movq %rdx, %r14  # friends
    movl %ecx, %r15d  # friendsSize
    movq %r8, %rbx  # returnSize
    leaq order_buf(%rip), %r11
    xorl %ecx, %ecx  # i
    xorl %r10d, %r10d  # 结果个数
.LrecoverOrderouter:
    cmpl %r13d, %ecx
    jge .LrecoverOrderdone
    movl (%r12,%rcx,4), %eax
    xorl %edx, %edx
.LrecoverOrderinner:
    cmpl %r15d, %edx
    jge .LrecoverOrdernext
    cmpl (%r14,%rdx,4), %eax
    je .LrecoverOrdertake
    incl %edx
    jmp .LrecoverOrderinner
.LrecoverOrdertake:
    movl %eax, (%r11,%r10,4)
    incl %r10d
.LrecoverOrdernext:
    incl %ecx
    jmp .LrecoverOrderouter
.LrecoverOrderdone:
    movl %r10d, (%rbx)
    movq %r11, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

