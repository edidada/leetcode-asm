# LeetCode 2438. Range Product Queries of Powers
# int *productQueries(int n, int **queries, int queriesSize,
#                     int *queriesColSize, int *returnSize)
# 把 n 拆成若干个 2 的幂，再对每个查询区间求乘积并取模 1e9+7。
#
# System V AMD64 ABI: edi = n, rsi = queries, edx = queriesSize,
#                     rcx = queriesColSize, r8 = returnSize, 返回值 rax

    .text
    .globl  productQueries
    .type   productQueries, @function
productQueries:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %r8, (%rsp)             # 保存 returnSize 指针

    movq    %rsi, %r12              # queries
    movl    %edx, %r13d             # queriesSize
    leaq    pq_powers(%rip), %rbp
    leaq    pq_result(%rip), %r14

    # 按位拆出 2 的幂
    xorl    %r15d, %r15d
    xorl    %ecx, %ecx
.Lpq_powers:
    cmpl    $31, %ecx
    jge     .Lpq_query_setup
    btl     %ecx, %edi
    jnc     .Lpq_power_next
    movl    $1, %eax
    shll    %cl, %eax
    movl    %eax, (%rbp,%r15,4)
    incl    %r15d
.Lpq_power_next:
    incl    %ecx
    jmp     .Lpq_powers

.Lpq_query_setup:
    xorl    %ebx, %ebx              # 查询下标
.Lpq_query_loop:
    cmpl    %r13d, %ebx
    jge     .Lpq_done
    movq    (%r12,%rbx,8), %r8
    movl    (%r8), %r9d             # l
    movl    4(%r8), %r10d           # r

    movl    $1, %eax                # 区间乘积
.Lpq_range:
    cmpl    %r10d, %r9d
    jg      .Lpq_store
    movl    (%rbp,%r9,4), %edx
    imulq   %rdx, %rax
    xorl    %edx, %edx
    movl    $1000000007, %r11d
    divq    %r11
    movq    %rdx, %rax
    incl    %r9d
    jmp     .Lpq_range

.Lpq_store:
    movl    %eax, (%r14,%rbx,4)
    incl    %ebx
    jmp     .Lpq_query_loop

.Lpq_done:
    movq    (%rsp), %rax
    movl    %r13d, (%rax)
    movq    %r14, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   productQueries, .-productQueries

    .bss
    .align  8
pq_powers:
    .zero   128
pq_result:
    .zero   400020

    .section .note.GNU-stack,"",@progbits