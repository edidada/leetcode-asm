# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1333. Filter Restaurants by Vegan-Friendly, Price and Distance
    # int* filterRestaurants(int** restaurants, int n, int* colSize,
    #                        int veganFriendly, int maxPrice, int maxDistance, int* returnSize)
    #
    # 先按条件过滤，写入 ratById[id]；再按 id 升序把 id 头插进 rating 桶，
    # 于是每个桶里的链表天然是 id 降序；最后 rating 从高到低输出。
    .bss
    .balign 16
ratById:
    .zero 100002 * 4
head33:
    .zero 100002 * 4
next33:
    .zero 100002 * 4
out33:
    .zero 100002 * 4
    .text
    .globl filterRestaurants
filterRestaurants:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rdi, %rbx  # restaurants
    movl %esi, %r12d  # n
    movl %ecx, (%rsp)  # veganFriendly
    movl %r8d, 4(%rsp)  # maxPrice
    movl %r9d, 8(%rsp)  # maxDistance
    movq 16(%rbp), %rax
    movq %rax, 16(%rsp)  # returnSize
    leaq ratById(%rip), %rdi
    movl $100002, %ecx
    movl $-1, %eax
    rep stosl
    # 过滤
    xorl %r13d, %r13d
.LfilterRestaurantsfl:
    cmpl %r12d, %r13d
    jge .LfilterRestaurantsfd
    movq (%rbx,%r13,8), %rax
    cmpl $1, (%rsp)
    jne .LfilterRestaurantsnp
    cmpl $1, 8(%rax)  # veganFriendly 标记
    jne .LfilterRestaurantsfln
.LfilterRestaurantsnp:
    movl 12(%rax), %edx  # price
    cmpl 4(%rsp), %edx
    jg .LfilterRestaurantsfln
    movl 16(%rax), %edx  # distance
    cmpl 8(%rsp), %edx
    jg .LfilterRestaurantsfln
    movl (%rax), %edx  # id
    movl 4(%rax), %ecx  # rating
    movslq %edx, %rdx
    leaq ratById(%rip), %rsi
    movl %ecx, (%rsi,%rdx,4)
.LfilterRestaurantsfln:
    incl %r13d
    jmp .LfilterRestaurantsfl
.LfilterRestaurantsfd:
    leaq head33(%rip), %rdi
    movl $100002, %ecx
    movl $-1, %eax
    rep stosl
    # 按 id 升序头插
    movl $1, %ecx
.LfilterRestaurantsbi:
    cmpl $100001, %ecx
    jge .LfilterRestaurantsbd
    leaq ratById(%rip), %rdi
    movl (%rdi,%rcx,4), %edx
    cmpl $-1, %edx
    je .LfilterRestaurantsbin
    movslq %edx, %rdx
    leaq head33(%rip), %rsi
    movl (%rsi,%rdx,4), %eax
    leaq next33(%rip), %rdi
    movl %eax, (%rdi,%rcx,4)
    movl %ecx, (%rsi,%rdx,4)
.LfilterRestaurantsbin:
    incl %ecx
    jmp .LfilterRestaurantsbi
.LfilterRestaurantsbd:
    leaq out33(%rip), %r15
    xorl %r14d, %r14d  # 输出个数
    movl $100000, %ecx
.LfilterRestaurantsol:
    testl %ecx, %ecx
    js .LfilterRestaurantsod
    leaq head33(%rip), %rsi
    movl (%rsi,%rcx,4), %eax
.LfilterRestaurantsow:
    cmpl $-1, %eax
    je .LfilterRestaurantsoln
    movl %eax, (%r15,%r14,4)
    incl %r14d
    leaq next33(%rip), %rdi
    movl (%rdi,%rax,4), %eax
    jmp .LfilterRestaurantsow
.LfilterRestaurantsoln:
    decl %ecx
    jmp .LfilterRestaurantsol
.LfilterRestaurantsod:
    movq 16(%rsp), %rcx
    movl %r14d, (%rcx)
    leaq out33(%rip), %rax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

