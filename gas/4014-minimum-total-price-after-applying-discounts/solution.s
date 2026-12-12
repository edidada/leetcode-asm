# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4014. Minimum Total Price After Applying Discounts
    # double minPrice(int *prices, int pricesSize, int *discounts, int discountsSize)
    # 排序后"贵的配大折扣"最省：价格降序、折扣降序，前 min(n,m) 对一一配对。
    #
    # System V AMD64 ABI: rdi = prices, esi = n, rdx = discounts, ecx = m
    .text
    .globl minPrice
minPrice:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # prices
    movl %esi, %r13d  # n
    movq %rdx, %r14  # discounts
    movl %ecx, %r15d  # m
    # 价格降序（插入排序）
    movl $1, %ecx
.LminPricepouter:
    cmpl %r13d, %ecx
    jge .LminPricedinit
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    movl %ecx, %r8d
.LminPricepshift:
    testl %r8d, %r8d
    jz .LminPricepplace
    movl %r8d, %eax
    decl %eax
    movslq %eax, %r9
    movl (%r12,%r9,4), %r10d
    cmpl %edx, %r10d
    jge .LminPricepplace
    movslq %r8d, %r9
    movl %r10d, (%r12,%r9,4)
    decl %r8d
    jmp .LminPricepshift
.LminPricepplace:
    movslq %r8d, %r9
    movl %edx, (%r12,%r9,4)
    incl %ecx
    jmp .LminPricepouter
.LminPricedinit:
    movl $1, %ecx
.LminPricedouter:
    cmpl %r15d, %ecx
    jge .LminPricesum
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edx
    movl %ecx, %r8d
.LminPricedshift:
    testl %r8d, %r8d
    jz .LminPricedplace
    movl %r8d, %eax
    decl %eax
    movslq %eax, %r9
    movl (%r14,%r9,4), %r10d
    cmpl %edx, %r10d
    jge .LminPricedplace
    movslq %r8d, %r9
    movl %r10d, (%r14,%r9,4)
    decl %r8d
    jmp .LminPricedshift
.LminPricedplace:
    movslq %r8d, %r9
    movl %edx, (%r14,%r9,4)
    incl %ecx
    jmp .LminPricedouter
.LminPricesum:
    # xmm0 = 原价总和
    xorpd %xmm0, %xmm0
    xorl %ecx, %ecx
.LminPricesloop:
    cmpl %r13d, %ecx
    jge .LminPricedisc
    movslq %ecx, %rax
    cvtsi2sdl (%r12,%rax,4), %xmm1
    addsd %xmm1, %xmm0
    incl %ecx
    jmp .LminPricesloop
.LminPricedisc:
    movl %r13d, %r8d
    cmpl %r15d, %r8d
    jle .LminPricepairinit
    movl %r15d, %r8d
.LminPricepairinit:
    xorl %ecx, %ecx
.LminPriceploop:
    cmpl %r8d, %ecx
    jge .LminPricedone
    movslq %ecx, %rax
    cvtsi2sdl (%r12,%rax,4), %xmm1  # p
    cvtsi2sdl (%r14,%rax,4), %xmm2  # d
    mulsd %xmm2, %xmm1
    movsd p100(%rip), %xmm3
    divsd %xmm3, %xmm1  # p*d/100
    subsd %xmm1, %xmm0
    incl %ecx
    jmp .LminPriceploop
.LminPricedone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .rodata
    .balign 8
p100:
    .double 100.0
    .section .note.GNU-stack,"",@progbits

