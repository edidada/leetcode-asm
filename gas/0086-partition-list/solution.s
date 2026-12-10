# LeetCode 86. Partition List
# struct ListNode *partition(struct ListNode *head, int x)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = head, esi = x，返回值 rax
# 两条哑结点链表（小于 x / 不小于 x）再拼接

    .text
    .globl  partition
    .type   partition, @function
partition:
    leaq    pl_less(%rip), %r8
    leaq    pl_great(%rip), %r9
    movq    $0, 8(%r8)
    movq    $0, 8(%r9)
    movq    %r8, %r10               # less 尾指针
    movq    %r9, %r11               # great 尾指针
.Lpt_loop:
    testq   %rdi, %rdi
    jz      .Lpt_join
    movq    8(%rdi), %rax           # 保存后继
    movl    (%rdi), %ecx
    cmpl    %esi, %ecx
    jge     .Lpt_great
    movq    %rdi, 8(%r10)
    movq    %rdi, %r10
    jmp     .Lpt_next
.Lpt_great:
    movq    %rdi, 8(%r11)
    movq    %rdi, %r11
.Lpt_next:
    movq    %rax, %rdi
    jmp     .Lpt_loop
.Lpt_join:
    movq    $0, 8(%r11)             # great 链收尾
    movq    8(%r9), %rax
    movq    %rax, 8(%r10)           # less 尾接 great 头
    movq    8(%r8), %rax
    testq   %rax, %rax
    jnz     .Lpt_out
    movq    8(%r9), %rax
.Lpt_out:
    ret
    .size   partition, .-partition

    .bss
    .align  8
pl_less:
    .zero   16
pl_great:
    .zero   16

    .section .note.GNU-stack,"",@progbits