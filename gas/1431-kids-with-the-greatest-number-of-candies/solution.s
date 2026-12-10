# LeetCode 1431. Kids With the Greatest Number of Candies
# bool *kidsWithCandies(int *candies, int candiesSize, int extraCandies,
#                       int *returnSize)
# 先求当前最大糖果数，再判断每个孩子加上额外糖果后能否达到最大值。
#
# System V AMD64 ABI: rdi = candies, esi = candiesSize,
#                     edx = extraCandies, rcx = returnSize

    .text
    .globl  kidsWithCandies
    .type   kidsWithCandies, @function
kidsWithCandies:
    leaq    kids_buffer(%rip), %r8
    movl    %esi, (%rcx)            # returnSize = candiesSize

    xorl    %r9d, %r9d              # max candies
    xorl    %r10d, %r10d
.Lkc_max_loop:
    cmpl    %esi, %r10d
    jge     .Lkc_fill_init
    movl    (%rdi,%r10,4), %eax
    cmpl    %r9d, %eax
    jle     .Lkc_m_next
    movl    %eax, %r9d
.Lkc_m_next:
    incl    %r10d
    jmp     .Lkc_max_loop

.Lkc_fill_init:
    xorl    %r10d, %r10d
.Lkc_fill:
    cmpl    %esi, %r10d
    jge     .Lkc_done
    movl    (%rdi,%r10,4), %eax
    addl    %edx, %eax
    cmpl    %r9d, %eax
    setge   %al
    movb    %al, (%r8,%r10)
    incl    %r10d
    jmp     .Lkc_fill

.Lkc_done:
    movq    %r8, %rax
    ret
    .size   kidsWithCandies, .-kidsWithCandies

    .bss
kids_buffer:
    .zero   200

    .section .note.GNU-stack,"",@progbits