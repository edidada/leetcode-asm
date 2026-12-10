# LeetCode 2070. Most Beautiful Item for Each Query
# int *maximumBeauty(int **items, int itemsSize, int *itemsColSize,
#                    int *queries, int queriesSize, int *returnSize)
# 把 (price, beauty) 打包成 64 位 key 后插入排序，预处理价格前缀最大 beauty，
# 每个查询二分最后一个 price 不大于 query 的物品。
#
# System V AMD64 ABI:
#   rdi = items, esi = itemsSize, rdx = itemsColSize,
#   rcx = queries, r8d = queriesSize, r9 = returnSize

    .text
    .globl  maximumBeauty
    .type   maximumBeauty, @function
maximumBeauty:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx
    movl    %esi, %r12d
    movq    %rcx, %r13
    movl    %r8d, %r14d
    movq    %r9, %r15

    leaq    beauty_keys(%rip), %r8
    xorl    %ecx, %ecx
.Lmb_build_keys:
    cmpl    %r12d, %ecx
    jge     .Lmb_sort
    movq    (%rbx,%rcx,8), %rax
    movslq  (%rax), %rdx
    shlq    $32, %rdx
    movl    4(%rax), %r9d
    orq     %r9, %rdx
    movq    %rdx, (%r8,%rcx,8)
    incl    %ecx
    jmp     .Lmb_build_keys

.Lmb_sort:
    movl    $1, %ecx
.Lmb_outer:
    cmpl    %r12d, %ecx
    jge     .Lmb_prefix_setup
    movq    (%r8,%rcx,8), %rdx
    movl    %ecx, %r9d
    decl    %r9d
.Lmb_inner:
    cmpl    $0, %r9d
    jl      .Lmb_place
    movq    (%r8,%r9,8), %rax
    cmpq    %rdx, %rax
    jle     .Lmb_place
    movq    %rax, 8(%r8,%r9,8)
    decl    %r9d
    jmp     .Lmb_inner
.Lmb_place:
    incl    %r9d
    movq    %rdx, (%r8,%r9,8)
    incl    %ecx
    jmp     .Lmb_outer

.Lmb_prefix_setup:
    leaq    beauty_best(%rip), %r9
    xorl    %ecx, %ecx
    xorl    %r10d, %r10d
.Lmb_prefix:
    cmpl    %r12d, %ecx
    jge     .Lmb_query_setup
    movl    (%r8,%rcx,8), %eax
    cmpl    %r10d, %eax
    jle     .Lmb_prefix_store
    movl    %eax, %r10d
.Lmb_prefix_store:
    movl    %r10d, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lmb_prefix

.Lmb_query_setup:
    leaq    beauty_result(%rip), %r10
    xorl    %ecx, %ecx
.Lmb_query_loop:
    cmpl    %r14d, %ecx
    jge     .Lmb_done
    movl    (%r13,%rcx,4), %r11d
    xorl    %esi, %esi
    movl    %r12d, %edi
.Lmb_bs:
    cmpl    %edi, %esi
    jge     .Lmb_bs_done
    leal    (%rsi,%rdi), %eax
    shrl    $1, %eax
    movq    (%r8,%rax,8), %rdx
    sarq    $32, %rdx
    cmpl    %r11d, %edx
    jle     .Lmb_go_right
    movl    %eax, %edi
    jmp     .Lmb_bs
.Lmb_go_right:
    leal    1(%rax), %esi
    jmp     .Lmb_bs
.Lmb_bs_done:
    xorl    %eax, %eax
    testl   %esi, %esi
    jz      .Lmb_store
    decl    %esi
    movl    (%r9,%rsi,4), %eax
.Lmb_store:
    movl    %eax, (%r10,%rcx,4)
    incl    %ecx
    jmp     .Lmb_query_loop

.Lmb_done:
    movl    %r14d, (%r15)
    movq    %r10, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumBeauty, .-maximumBeauty

    .bss
    .align  8
beauty_keys:
    .zero   800000
beauty_best:
    .zero   400000
beauty_result:
    .zero   400000

    .section .note.GNU-stack,"",@progbits