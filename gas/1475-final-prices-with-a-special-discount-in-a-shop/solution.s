# LeetCode 1475. Final Prices With a Special Discount in a Shop
# int *finalPrices(int *prices, int pricesSize, int *returnSize)
# 对每个价格向右找第一个小于等于它的价格作为折扣，找不到则不打折。
#
# System V AMD64 ABI: rdi = prices, esi = pricesSize, rdx = returnSize

    .text
    .globl  finalPrices
    .type   finalPrices, @function
finalPrices:
    leaq    discount_buffer(%rip), %r8
    movl    %esi, (%rdx)            # returnSize = pricesSize
    xorl    %ecx, %ecx              # i

.Lfp_outer:
    cmpl    %esi, %ecx
    jge     .Lfp_done
    movl    (%rdi,%rcx,4), %r9d     # price
    movl    %r9d, %r10d             # final price
    leal    1(%rcx), %r11d          # j
.Lfp_inner:
    cmpl    %esi, %r11d
    jge     .Lfp_store
    movl    (%rdi,%r11,4), %eax
    cmpl    %r9d, %eax
    jg      .Lfp_j_next
    subl    %eax, %r10d
    jmp     .Lfp_store
.Lfp_j_next:
    incl    %r11d
    jmp     .Lfp_inner
.Lfp_store:
    movl    %r10d, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lfp_outer

.Lfp_done:
    movq    %r8, %rax
    ret
    .size   finalPrices, .-finalPrices

    .bss
    .align  4
discount_buffer:
    .zero   2000

    .section .note.GNU-stack,"",@progbits