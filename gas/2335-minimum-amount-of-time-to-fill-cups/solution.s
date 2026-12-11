# LeetCode 2335. Minimum Amount of Time to Fill Cups
# int fillCups(int *amount, int amountSize)
# 每次最多接两杯不同的水。答案 = max(最大杯数, ceil(总杯数 / 2))。
#
# System V AMD64 ABI: rdi = amount, esi = amountSize, 返回值 eax

    .text
    .globl  fillCups
    .type   fillCups, @function
fillCups:
    xorl    %eax, %eax              # sum
    xorl    %r8d, %r8d              # maximum
    xorl    %ecx, %ecx

.Lfc_loop:
    cmpl    %esi, %ecx
    jge     .Lfc_calc
    movl    (%rdi,%rcx,4), %edx
    addl    %edx, %eax
    cmpl    %r8d, %edx
    jle     .Lfc_skip
    movl    %edx, %r8d
.Lfc_skip:
    incl    %ecx
    jmp     .Lfc_loop

.Lfc_calc:
    leal    1(%rax), %edx
    sarl    $1, %edx                # ceil(sum / 2)
    cmpl    %edx, %r8d
    jge     .Lfc_use_max
    movl    %edx, %eax
    ret

.Lfc_use_max:
    movl    %r8d, %eax
    ret
    .size   fillCups, .-fillCups

    .section .note.GNU-stack,"",@progbits