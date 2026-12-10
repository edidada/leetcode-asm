# LeetCode 1979. Find Greatest Common Divisor of Array
# int findGCD(int *nums, int numsSize)
# 先求数组最小值与最大值，再用欧几里得算法求它们的最大公约数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  findGCD
    .type   findGCD, @function
findGCD:
    movl    (%rdi), %r8d            # min
    movl    (%rdi), %r9d            # max
    movl    $1, %ecx

.Lfg_loop:
    cmpl    %esi, %ecx
    jge     .Lfg_gcd
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jge     .Lfg_check_max
    movl    %eax, %r8d
.Lfg_check_max:
    cmpl    %r9d, %eax
    jle     .Lfg_next
    movl    %eax, %r9d
.Lfg_next:
    incl    %ecx
    jmp     .Lfg_loop

.Lfg_gcd:
    movl    %r8d, %eax
    movl    %r9d, %ecx
.Lfg_euclid:
    testl   %ecx, %ecx
    jz      .Lfg_done
    xorl    %edx, %edx
    divl    %ecx                    # eax = a / b, edx = a % b
    movl    %ecx, %eax
    movl    %edx, %ecx
    jmp     .Lfg_euclid

.Lfg_done:
    ret
    .size   findGCD, .-findGCD

    .section .note.GNU-stack,"",@progbits