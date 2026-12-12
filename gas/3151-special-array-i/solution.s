# LeetCode 3151. Special Array I
# bool isArraySpecial(int *nums, int numsSize)
# 检查每一对相邻元素是否奇偶性不同。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 al

    .text
    .globl  isArraySpecial
    .type   isArraySpecial, @function
isArraySpecial:
    movl    $1, %eax                # assume special
    movl    $1, %ecx
.Lias_loop:
    cmpl    %esi, %ecx
    jge     .Lias_done
    movl    (%rdi,%rcx,4), %edx
    movl    -4(%rdi,%rcx,4), %r8d
    xorl    %r8d, %edx
    testl   $1, %edx                # parity differs?
    jz      .Lias_not_special
    incl    %ecx
    jmp     .Lias_loop

.Lias_not_special:
    xorl    %eax, %eax
.Lias_done:
    ret
    .size   isArraySpecial, .-isArraySpecial

    .section .note.GNU-stack,"",@progbits