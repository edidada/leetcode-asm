# LeetCode 2525. Categorize Box According to Criteria
# char *categorizeBox(int length, int width, int height, int mass)
# 任一维 >= 10^4 或体积 >= 10^9 为 Bulky；mass >= 100 为 Heavy。
#
# System V AMD64 ABI: edi = length, esi = width, edx = height, ecx = mass
# 返回值 rax 指向只读字符串

    .text
    .globl  categorizeBox
    .type   categorizeBox, @function
categorizeBox:
    xorl    %r8d, %r8d              # bulky = 0
    cmpl    $10000, %edi
    jge     .Lcb_bulky
    cmpl    $10000, %esi
    jge     .Lcb_bulky
    cmpl    $10000, %edx
    jge     .Lcb_bulky
    # 各维都小于 10^4 时体积必小于 10^12，64 位乘法不会溢出
    movl    %edi, %eax
    movl    %esi, %r9d
    imulq   %r9, %rax
    movl    %edx, %r10d
    imulq   %r10, %rax
    cmpq    $1000000000, %rax
    jl      .Lcb_not_bulky
.Lcb_bulky:
    movl    $1, %r8d
.Lcb_not_bulky:
    xorl    %r9d, %r9d              # heavy = 0
    cmpl    $100, %ecx
    jl      .Lcb_not_heavy
    movl    $1, %r9d
.Lcb_not_heavy:
    testl   %r8d, %r8d
    jz      .Lcb_check_heavy
    testl   %r9d, %r9d
    jz      .Lcb_only_bulky
    leaq    box_both(%rip), %rax
    ret
.Lcb_only_bulky:
    leaq    box_bulky(%rip), %rax
    ret

.Lcb_check_heavy:
    testl   %r9d, %r9d
    jz      .Lcb_neither
    leaq    box_heavy(%rip), %rax
    ret
.Lcb_neither:
    leaq    box_neither(%rip), %rax
    ret
    .size   categorizeBox, .-categorizeBox

    .section .rodata
box_bulky:
    .asciz  "Bulky"
box_heavy:
    .asciz  "Heavy"
box_both:
    .asciz  "Both"
box_neither:
    .asciz  "Neither"

    .section .note.GNU-stack,"",@progbits