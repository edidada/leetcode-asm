# LeetCode 2497. Maximum Star Sum of a Graph
# int maxStarSum(int *vals, int valsSize, int **edges, int edgesSize,
#                int *edgesColSize, int k)
# 建邻接表。对每个中心节点，用一个大小为 k 的小根堆维护邻接点中最大的
# 至多 k 个正值，堆内元素和加上自身值即为该中心的星和。取全局最大值。
#
# System V AMD64 ABI: rdi = vals, esi = valsSize, rdx = edges, ecx = edgesSize,
#                     r8 = edgesColSize, r9d = k

    .text
    .globl  maxStarSum
    .type   maxStarSum, @function
maxStarSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r13              # vals
    movl    %esi, %r14d             # n
    movl    %r9d, %r12d             # k
    movq    %rdx, %rsi              # edges
    movl    %ecx, %r9d              # edgesSize

    leaq    mss_head(%rip), %rbx
    leaq    mss_to(%rip), %rbp
    leaq    mss_next(%rip), %r15

    movq    %rbx, %rdi
    movl    %r14d, %ecx
    movl    $-1, %eax
    cld
    rep stosl

    xorl    %r8d, %r8d
.Lmss_build:
    cmpl    %r9d, %r8d
    jge     .Lmss_built
    movq    (%rsi,%r8,8), %rax
    movl    (%rax), %edi
    movl    4(%rax), %ecx
    leal    (%r8,%r8), %eax
    movl    %ecx, (%rbp,%rax,4)
    movl    (%rbx,%rdi,4), %r11d
    movl    %r11d, (%r15,%rax,4)
    movl    %eax, (%rbx,%rdi,4)
    incl    %eax
    movl    %edi, (%rbp,%rax,4)
    movl    (%rbx,%rcx,4), %r11d
    movl    %r11d, (%r15,%rax,4)
    movl    %eax, (%rbx,%rcx,4)
    incl    %r8d
    jmp     .Lmss_build

.Lmss_built:
    leaq    mss_heap(%rip), %r10
    movl    $0x80000000, %eax
    movl    %eax, (%rsp)            # best
    xorl    %r8d, %r8d              # center i

.Lmss_node:
    cmpl    %r14d, %r8d
    jge     .Lmss_done
    xorl    %r9d, %r9d              # heap size
    movl    (%rbx,%r8,4), %ecx
.Lmss_nbr:
    cmpl    $-1, %ecx
    je      .Lmss_nbr_done
    movl    (%rbp,%rcx,4), %edi
    movl    (%r13,%rdi,4), %edx
    cmpl    $0, %edx
    jle     .Lmss_nbr_next

    # push edx into heap
    movl    %r9d, %eax
.Lmss_push_up:
    testl   %eax, %eax
    jz      .Lmss_push_put
    leal    -1(%rax), %esi
    sarl    $1, %esi
    movl    (%r10,%rsi,4), %r11d
    cmpl    %edx, %r11d
    jle     .Lmss_push_put
    movl    %r11d, (%r10,%rax,4)
    movl    %esi, %eax
    jmp     .Lmss_push_up
.Lmss_push_put:
    movl    %edx, (%r10,%rax,4)
    incl    %r9d
    cmpl    %r12d, %r9d
    jle     .Lmss_nbr_next

    # 堆大小超过 k，弹出最小值
    decl    %r9d
    movl    (%r10,%r9,4), %edx
    xorl    %eax, %eax
.Lmss_pop_down:
    leal    1(%rax,%rax), %esi
    cmpl    %r9d, %esi
    jge     .Lmss_pop_end
    leal    1(%rsi), %r11d
    cmpl    %r9d, %r11d
    jge     .Lmss_pop_child
    movl    (%r10,%r11,4), %edi
    cmpl    (%r10,%rsi,4), %edi
    jge     .Lmss_pop_child
    movl    %r11d, %esi
.Lmss_pop_child:
    movl    (%r10,%rsi,4), %edi
    cmpl    %edx, %edi
    jge     .Lmss_pop_end
    movl    %edi, (%r10,%rax,4)
    movl    %esi, %eax
    jmp     .Lmss_pop_down
.Lmss_pop_end:
    movl    %edx, (%r10,%rax,4)
.Lmss_nbr_next:
    movl    (%r15,%rcx,4), %ecx
    jmp     .Lmss_nbr

.Lmss_nbr_done:
    xorl    %edx, %edx
    xorl    %eax, %eax
.Lmss_sum:
    cmpl    %r9d, %eax
    jge     .Lmss_sum_done
    addl    (%r10,%rax,4), %edx
    incl    %eax
    jmp     .Lmss_sum
.Lmss_sum_done:
    addl    (%r13,%r8,4), %edx
    cmpl    (%rsp), %edx
    jle     .Lmss_next_node
    movl    %edx, (%rsp)
.Lmss_next_node:
    incl    %r8d
    jmp     .Lmss_node

.Lmss_done:
    movl    (%rsp), %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxStarSum, .-maxStarSum

    .bss
    .align  4
mss_head:
    .zero   400020
mss_to:
    .zero   800040
mss_next:
    .zero   800040
mss_heap:
    .zero   400020

    .section .note.GNU-stack,"",@progbits