# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1833. Maximum Ice Cream Bars
    # int maxIceCream(int *costs, int costsSize, int coins)
    # 计数排序后从最便宜的开始买，能买多少买多少。
    #
    # System V AMD64 ABI: rdi = costs, esi = n, edx = coins
    .bss
    .balign 8
ic_cnt:
    .zero 100002 * 4
    .text
    .globl maxIceCream
maxIceCream:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %r12  # costs
    movl %esi, %r13d  # n
    movl %edx, %r14d  # coins
    leaq ic_cnt(%rip), %rbx
    # 清零计数
    xorl %ecx, %ecx
.LmaxIceCreamclear:
    cmpl $100002, %ecx
    jge .LmaxIceCreamfill
    movl $0, (%rbx,%rcx,4)
    incl %ecx
    jmp .LmaxIceCreamclear
.LmaxIceCreamfill:
    xorl %ecx, %ecx
.LmaxIceCreamfillloop:
    cmpl %r13d, %ecx
    jge .LmaxIceCreambuyinit
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    movslq %edx, %rdx
    incl (%rbx,%rdx,4)
    incl %ecx
    jmp .LmaxIceCreamfillloop
.LmaxIceCreambuyinit:
    xorl %r8d, %r8d  # 已买数量
    movl $1, %ecx  # 价格
.LmaxIceCreambuy:
    cmpl $100000, %ecx
    jg .LmaxIceCreamdone
    testl %r14d, %r14d
    jz .LmaxIceCreamdone
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r9d  # 该价格的库存
    testl %r9d, %r9d
    jz .LmaxIceCreamnextprice
    # 最多能买 min(库存, coins / 价格)
    movl %r14d, %eax
    xorl %edx, %edx
    divl %ecx  # eax = coins / price
    cmpl %r9d, %eax
    jle .LmaxIceCreamafford
    movl %r9d, %eax
.LmaxIceCreamafford:
    testl %eax, %eax
    jz .LmaxIceCreamdone
    addl %eax, %r8d
    movl %eax, %edx
    imull %ecx, %edx
    subl %edx, %r14d
.LmaxIceCreamnextprice:
    incl %ecx
    jmp .LmaxIceCreambuy
.LmaxIceCreamdone:
    movl %r8d, %eax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

