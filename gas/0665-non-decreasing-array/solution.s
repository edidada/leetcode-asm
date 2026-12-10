# LeetCode 665. Non-decreasing Array
# bool checkPossibility(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 al
# 最多允许修改一个元素：遇到下降时按贪心选择改哪一侧

    .text
    .globl  checkPossibility
    .type   checkPossibility, @function
checkPossibility:
    xorl    %eax, %eax              # 已修改次数
    movl    $1, %ecx
.Lnp_loop:
    cmpl    %esi, %ecx
    jge     .Lnp_true
    movl    -4(%rdi,%rcx,4), %edx
    cmpl    (%rdi,%rcx,4), %edx
    jle     .Lnp_next
    incl    %eax
    cmpl    $1, %eax
    jg      .Lnp_false
    cmpl    $2, %ecx
    jl      .Lnp_set_previous
    movl    -8(%rdi,%rcx,4), %r8d
    cmpl    (%rdi,%rcx,4), %r8d
    jle     .Lnp_set_previous
    movl    -4(%rdi,%rcx,4), %edx
    movl    %edx, (%rdi,%rcx,4)     # 抬高当前元素
    jmp     .Lnp_next
.Lnp_set_previous:
    movl    (%rdi,%rcx,4), %edx
    movl    %edx, -4(%rdi,%rcx,4)   # 压低前一个元素
.Lnp_next:
    incl    %ecx
    jmp     .Lnp_loop
.Lnp_true:
    movl    $1, %eax
    ret
.Lnp_false:
    xorl    %eax, %eax
    ret
    .size   checkPossibility, .-checkPossibility

    .section .note.GNU-stack,"",@progbits