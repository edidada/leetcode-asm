# LeetCode 896. Monotonic Array
# bool isMonotonic(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 al
# 同时维护“可能递增”和“可能递减”两个标志

    .text
    .globl  isMonotonic
    .type   isMonotonic, @function
isMonotonic:
    movl    $1, %edx                # 仍可能递增
    movl    $1, %ecx                # 仍可能递减
    xorl    %eax, %eax              # 下标
.Lmo_loop:
    cmpl    %esi, %eax
    jge     .Lmo_check
    testl   %eax, %eax
    jz      .Lmo_next
    movl    (%rdi,%rax,4), %r8d
    cmpl    -4(%rdi,%rax,4), %r8d
    jg      .Lmo_greater
    jl      .Lmo_less
    jmp     .Lmo_next
.Lmo_greater:
    xorl    %ecx, %ecx              # 出现上升，排除递减
    jmp     .Lmo_next
.Lmo_less:
    xorl    %edx, %edx              # 出现下降，排除递增
.Lmo_next:
    incl    %eax
    jmp     .Lmo_loop
.Lmo_check:
    orl     %ecx, %edx
    setne   %al
    movzbl  %al, %eax
    ret
    .size   isMonotonic, .-isMonotonic

    .section .note.GNU-stack,"",@progbits