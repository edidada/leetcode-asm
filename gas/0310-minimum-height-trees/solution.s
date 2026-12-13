# LeetCode 310. Minimum Height Trees
# int *findMinHeightTrees(int n, int **edges, int edgesSize, int *edgesColSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 反复剥离叶子，剩余节点数降到 1 或 2 时收集未删除节点。

    .bss
    .align 4
head310: .zero 8020
deg310:  .zero 8020
rm310:   .zero 8020
to310:   .zero 16020
nxt310:  .zero 16020
c310:    .zero 8020
nx310:   .zero 8020
res310:  .zero 8020

    .text
    .globl  findMinHeightTrees
    .type   findMinHeightTrees, @function
findMinHeightTrees:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    movq    %rsi, %rbp
    movl    %edx, %r11d
    movq    %rcx, %r15

    leaq    head310(%rip), %r13
    leaq    deg310(%rip), %r14
    leaq    to310(%rip), %rbx
    leaq    nxt310(%rip), %r10
    leaq    rm310(%rip), %rdi

    xorl    %ecx, %ecx
.Lmt_init:
    cmpl    %r12d, %ecx
    jge     .Lmt_init_done
    movl    $-1, (%r13,%rcx,4)
    movl    $0, (%r14,%rcx,4)
    movl    $0, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Lmt_init
.Lmt_init_done:
    xorl    %r8d, %r8d
.Lmt_edges:
    cmpl    %r11d, %r8d
    jge     .Lmt_edges_done
    movq    (%rbp,%r8,8), %rax
    movl    (%rax), %ecx
    movl    4(%rax), %edx
    leal    (%r8,%r8), %eax
    movl    %edx, (%rbx,%rax,4)
    movl    (%r13,%rcx,4), %esi
    movl    %esi, (%r10,%rax,4)
    movl    %eax, (%r13,%rcx,4)
    incl    (%r14,%rcx,4)
    incl    %eax
    movl    %ecx, (%rbx,%rax,4)
    movl    (%r13,%rdx,4), %esi
    movl    %esi, (%r10,%rax,4)
    movl    %eax, (%r13,%rdx,4)
    incl    (%r14,%rdx,4)
    incl    %r8d
    jmp     .Lmt_edges
.Lmt_edges_done:
    movl    $0, (%r15)
    cmpl    $1, %r12d
    jg      .Lmt_peel_init
    leaq    res310(%rip), %rax
    movl    $0, (%rax)
    movl    $1, (%r15)
    jmp     .Lmt_ret
.Lmt_peel_init:
    leaq    c310(%rip), %rsi
    leaq    nx310(%rip), %r9
    xorl    %ecx, %ecx
    xorl    %ebp, %ebp
.Lmt_leaves:
    cmpl    %r12d, %ecx
    jge     .Lmt_leaves_done
    cmpl    $1, (%r14,%rcx,4)
    jg      .Lmt_l_next
    movl    %ecx, (%rsi,%rbp,4)
    incl    %ebp
.Lmt_l_next:
    incl    %ecx
    jmp     .Lmt_leaves
.Lmt_leaves_done:
    movl    %r12d, %r8d
.Lmt_round:
    cmpl    $2, %r8d
    jle     .Lmt_collect
    xorl    %r11d, %r11d
    xorl    %ecx, %ecx
.Lmt_mark:
    cmpl    %ebp, %ecx
    jge     .Lmt_mark_done
    movl    (%rsi,%rcx,4), %eax
    movl    $1, (%rdi,%rax,4)
    incl    %ecx
    jmp     .Lmt_mark
.Lmt_mark_done:
    xorl    %ecx, %ecx
.Lmt_expand:
    cmpl    %ebp, %ecx
    jge     .Lmt_expand_done
    movl    (%rsi,%rcx,4), %eax
    movl    (%r13,%rax,4), %edx
.Lmt_nb:
    cmpl    $-1, %edx
    je      .Lmt_nb_done
    movl    (%rbx,%rdx,4), %eax
    cmpl    $0, (%rdi,%rax,4)
    jne     .Lmt_nb_next
    decl    (%r14,%rax,4)
    cmpl    $1, (%r14,%rax,4)
    jne     .Lmt_nb_next
    movl    %eax, (%r9,%r11,4)
    incl    %r11d
.Lmt_nb_next:
    movl    (%r10,%rdx,4), %edx
    jmp     .Lmt_nb
.Lmt_nb_done:
    incl    %ecx
    jmp     .Lmt_expand
.Lmt_expand_done:
    subl    %ebp, %r8d
    xorl    %ecx, %ecx
.Lmt_cp:
    cmpl    %r11d, %ecx
    jge     .Lmt_cp_done
    movl    (%r9,%rcx,4), %eax
    movl    %eax, (%rsi,%rcx,4)
    incl    %ecx
    jmp     .Lmt_cp
.Lmt_cp_done:
    movl    %r11d, %ebp
    jmp     .Lmt_round
.Lmt_collect:
    leaq    res310(%rip), %r9
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Lmt_coll:
    cmpl    %r12d, %ecx
    jge     .Lmt_coll_done
    cmpl    $0, (%rdi,%rcx,4)
    jne     .Lmt_coll_next
    movl    %ecx, (%r9,%rdx,4)
    incl    %edx
.Lmt_coll_next:
    incl    %ecx
    jmp     .Lmt_coll
.Lmt_coll_done:
    movl    %edx, (%r15)
    movq    %r9, %rax
.Lmt_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findMinHeightTrees, .-findMinHeightTrees

    .section .note.GNU-stack,"",@progbits