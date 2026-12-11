# LeetCode 2583. Kth Largest Sum in a Binary Tree
# long long kthLargestLevelSum(struct TreeNode *root, int k)
# 用静态队列做 BFS，逐层累加节点值得到每层和；把所有层和排序（升序）后，
# 第 k 大的层和即 sums[层数 - k]。层数不足 k 时返回 -1。
#
# TreeNode 布局: val 在 0, left 在 8, right 在 16。
# System V AMD64 ABI: rdi = root, esi = k, 返回值 rax

    .text
    .globl  kthLargestLevelSum
    .type   kthLargestLevelSum, @function
kthLargestLevelSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r12              # root
    movl    %esi, %r13d             # k
    testq   %r12, %r12
    jz      .Lkls_no_levels

    leaq    bt_queue(%rip), %rbx
    leaq    bt_sums(%rip), %r14
    movq    %r12, (%rbx)
    movl    $0, bt_head(%rip)
    movl    $1, bt_tail(%rip)
    movl    $0, bt_levels(%rip)
.Lkls_bfs:
    movl    bt_head(%rip), %eax
    movl    bt_tail(%rip), %ecx
    cmpl    %ecx, %eax
    jge     .Lkls_bfs_done
    movl    %ecx, %r15d             # 本层结束位置
    xorl    %ebp, %ebp              # 本层和
.Lkls_level:
    movl    bt_head(%rip), %eax
    cmpl    %r15d, %eax
    jge     .Lkls_level_end
    movq    (%rbx,%rax,8), %rdx
    incl    %eax
    movl    %eax, bt_head(%rip)
    movslq  (%rdx), %rcx
    addq    %rcx, %rbp
    movq    8(%rdx), %rdi
    testq   %rdi, %rdi
    jz      .Lkls_no_left
    movl    bt_tail(%rip), %eax
    movq    %rdi, (%rbx,%rax,8)
    incl    %eax
    movl    %eax, bt_tail(%rip)
.Lkls_no_left:
    movq    16(%rdx), %rdi
    testq   %rdi, %rdi
    jz      .Lkls_level
    movl    bt_tail(%rip), %eax
    movq    %rdi, (%rbx,%rax,8)
    incl    %eax
    movl    %eax, bt_tail(%rip)
    jmp     .Lkls_level
.Lkls_level_end:
    movl    bt_levels(%rip), %eax
    movq    %rbp, (%r14,%rax,8)
    incl    %eax
    movl    %eax, bt_levels(%rip)
    jmp     .Lkls_bfs
.Lkls_bfs_done:
    movl    bt_levels(%rip), %eax
    cmpl    %eax, %r13d
    jg      .Lkls_no_levels
    movq    %r14, %rdi
    movl    %eax, %esi
    call    .Lhs64_sort
    movl    bt_levels(%rip), %eax
    subl    %r13d, %eax
    movq    (%r14,%rax,8), %rax
    jmp     .Lkls_ret
.Lkls_no_levels:
    movq    $-1, %rax
.Lkls_ret:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   kthLargestLevelSum, .-kthLargestLevelSum

# hs64_sift(long long *a, int n, int i) —— 大顶堆下沉
.Lhs64_sift:
    movl    %esi, %esi
    movl    %edx, %edx
.Lh64_outer:
    movl    %edx, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %esi, %eax
    jge     .Lh64_done
    movl    %eax, %r8d
    leal    1(%rax), %r9d
    cmpl    %esi, %r9d
    jge     .Lh64_cmp
    movq    (%rdi,%r9,8), %r10
    movq    (%rdi,%rax,8), %r11
    cmpq    %r11, %r10
    jle     .Lh64_cmp
    movl    %r9d, %r8d
.Lh64_cmp:
    movq    (%rdi,%rdx,8), %r10
    movq    (%rdi,%r8,8), %r11
    cmpq    %r10, %r11
    jle     .Lh64_done
    movq    %r11, (%rdi,%rdx,8)
    movq    %r10, (%rdi,%r8,8)
    movl    %r8d, %edx
    jmp     .Lh64_outer
.Lh64_done:
    ret

# hs64_sort(long long *a, int n) —— 原地堆排序（升序）
.Lhs64_sort:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %r13d, %ebx
    sarl    $1, %ebx
    decl    %ebx
.Lh64s_build:
    cmpl    $0, %ebx
    jl      .Lh64s_built
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %ebx, %edx
    call    .Lhs64_sift
    decl    %ebx
    jmp     .Lh64s_build
.Lh64s_built:
    movl    %r13d, %ebp
    decl    %ebp
.Lh64s_extract:
    cmpl    $0, %ebp
    jle     .Lh64s_done
    movq    (%r12), %rax
    movq    (%r12,%rbp,8), %rcx
    movq    %rcx, (%r12)
    movq    %rax, (%r12,%rbp,8)
    movq    %r12, %rdi
    movl    %ebp, %esi
    xorl    %edx, %edx
    call    .Lhs64_sift
    decl    %ebp
    jmp     .Lh64s_extract
.Lh64s_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
bt_queue:
    .zero   800040
bt_sums:
    .zero   800040
bt_head:
    .zero   4
bt_tail:
    .zero   4
bt_levels:
    .zero   4

    .section .note.GNU-stack,"",@progbits