# LeetCode 3159. Find Occurrences of an Element in an Array
# int *occurrencesOfElement(int *nums, int numsSize, int *queries,
#                           int queriesSize, int x, int *returnSize)
# 先记录 x 每次出现的下标，然后对每个查询 q：
# 若 q 不超过出现次数，答案为第 q 次出现的下标，否则为 -1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
#                     ecx = queriesSize, r8d = x, r9 = returnSize

    .text
    .globl  occurrencesOfElement
    .type   occurrencesOfElement, @function
occurrencesOfElement:
    leaq    oe_pos(%rip), %r10
    xorl    %eax, %eax              # 出现次数
    xorl    %r11d, %r11d            # i
.Loe_scan:
    cmpl    %esi, %r11d
    jge     .Loe_scan_done
    cmpl    %r8d, (%rdi,%r11,4)
    jne     .Loe_next
    movl    %r11d, (%r10,%rax,4)
    incl    %eax
.Loe_next:
    incl    %r11d
    jmp     .Loe_scan
.Loe_scan_done:
    movl    %ecx, (%r9)             # *returnSize = queriesSize
    leaq    oe_res(%rip), %r8
    xorl    %r11d, %r11d            # i
.Loe_ql:
    cmpl    %ecx, %r11d
    jge     .Loe_done
    movl    (%rdx,%r11,4), %esi     # 第 q 次出现
    cmpl    %eax, %esi
    ja      .Loe_miss
    movl    -4(%r10,%rsi,4), %esi
    movl    %esi, (%r8,%r11,4)
    jmp     .Loe_qnext
.Loe_miss:
    movl    $-1, (%r8,%r11,4)
.Loe_qnext:
    incl    %r11d
    jmp     .Loe_ql
.Loe_done:
    movq    %r8, %rax
    ret
    .size   occurrencesOfElement, .-occurrencesOfElement

    .bss
    .align  4
oe_pos:
    .zero   400020
oe_res:
    .zero   400020

    .section .note.GNU-stack,"",@progbits