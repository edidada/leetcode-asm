# LeetCode 230. Kth Smallest Element in a BST
# int kthSmallest(struct TreeNode *root, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = root, esi = k
# 中序计数遍历，计数到 k 即锁定答案

    .text
    .globl  kthSmallest
    .type   kthSmallest, @function
kthSmallest:
    pushq   %rbx
    movl    $0, kb_cnt(%rip)
    movl    $0, kb_val(%rip)
    movl    %esi, kb_k(%rip)
    call    .Lkb_walk
    movl    kb_val(%rip), %eax
    popq    %rbx
    ret
    .size   kthSmallest, .-kthSmallest

.Lkb_walk:
    testq   %rdi, %rdi
    jz      .Lkb_ret
    movl    kb_cnt(%rip), %eax
    cmpl    kb_k(%rip), %eax
    jge     .Lkb_ret                # 已找到足够元素
    pushq   %rbx
    movq    %rdi, %rbx
    movq    8(%rbx), %rdi
    call    .Lkb_walk
    movl    kb_cnt(%rip), %eax
    cmpl    kb_k(%rip), %eax
    jge     .Lkb_pop
    incl    %eax
    movl    %eax, kb_cnt(%rip)
    movl    (%rbx), %ecx
    movl    %ecx, kb_val(%rip)      # 记录当前第 cnt 小的值
.Lkb_pop:
    movq    16(%rbx), %rdi
    call    .Lkb_walk
    popq    %rbx
.Lkb_ret:
    ret

    .bss
    .align  4
kb_cnt:
    .zero   4
kb_val:
    .zero   4
kb_k:
    .zero   4

    .section .note.GNU-stack,"",@progbits