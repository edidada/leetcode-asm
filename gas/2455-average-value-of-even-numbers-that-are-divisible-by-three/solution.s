# LeetCode 2455. Average Value of Even Numbers That Are Divisible by Three
# int averageValue(int *nums, int numsSize)
# 累加所有既是偶数又能被 3 整除的元素，最后返回整数平均值；
# 若没有满足条件的元素则返回 0。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  averageValue
    .type   averageValue, @function
averageValue:
    movl    $3, %r11d               # 除数常量
    xorl    %r8d, %r8d              # 总和
    xorl    %r9d, %r9d              # 个数
    xorl    %ecx, %ecx
.Lav_loop:
    cmpl    %esi, %ecx
    jge     .Lav_done
    movl    (%rdi,%rcx,4), %r10d
    testb   $1, %r10b               # 偶数
    jnz     .Lav_next
    movl    %r10d, %eax
    xorl    %edx, %edx
    divl    %r11d
    testl   %edx, %edx              # 能被 3 整除
    jnz     .Lav_next
    addl    %r10d, %r8d
    incl    %r9d
.Lav_next:
    incl    %ecx
    jmp     .Lav_loop

.Lav_done:
    testl   %r9d, %r9d
    jz      .Lav_zero
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %r9d                    # 整数平均值
    ret
.Lav_zero:
    xorl    %eax, %eax
    ret
    .size   averageValue, .-averageValue

    .section .note.GNU-stack,"",@progbits