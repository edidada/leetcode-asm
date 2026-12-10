# LeetCode 860. Lemonade Change
# bool lemonadeChange(int *bills, int billsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = bills, esi = billsSize, 返回值 al
# 贪心找零：优先用 10 + 5，其次用三张 5

    .text
    .globl  lemonadeChange
    .type   lemonadeChange, @function
lemonadeChange:
    xorl    %eax, %eax              # 5 美元张数
    xorl    %edx, %edx              # 10 美元张数
    xorl    %ecx, %ecx
.Llc2_loop:
    cmpl    %esi, %ecx
    jge     .Llc2_true
    movl    (%rdi,%rcx,4), %r8d
    cmpl    $5, %r8d
    jne     .Llc2_not_five
    incl    %eax
    jmp     .Llc2_next
.Llc2_not_five:
    cmpl    $10, %r8d
    jne     .Llc2_twenty
    testl   %eax, %eax
    jz      .Llc2_false             # 没有 5 元可找
    decl    %eax
    incl    %edx
    jmp     .Llc2_next
.Llc2_twenty:
    testl   %edx, %edx
    jz      .Llc2_three_fives
    testl   %eax, %eax
    jz      .Llc2_three_fives
    decl    %edx                    # 10 + 5 找零
    decl    %eax
    jmp     .Llc2_next
.Llc2_three_fives:
    cmpl    $3, %eax
    jl      .Llc2_false
    subl    $3, %eax
.Llc2_next:
    incl    %ecx
    jmp     .Llc2_loop
.Llc2_true:
    movl    $1, %eax
    ret
.Llc2_false:
    xorl    %eax, %eax
    ret
    .size   lemonadeChange, .-lemonadeChange

    .section .note.GNU-stack,"",@progbits