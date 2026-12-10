# LeetCode 1486. XOR Operation in an Array
# int xorOperation(int n, int start)
# 构造 nums[i] = start + 2 * i，把所有元素异或起来。
#
# System V AMD64 ABI: edi = n, esi = start, 返回值 eax

    .text
    .globl  xorOperation
    .type   xorOperation, @function
xorOperation:
    xorl    %eax, %eax              # result
    xorl    %ecx, %ecx              # i

.Lxo_loop:
    cmpl    %edi, %ecx
    jge     .Lxo_done
    leal    (%rsi,%rcx,2), %edx     # start + 2 * i
    xorl    %edx, %eax
    incl    %ecx
    jmp     .Lxo_loop

.Lxo_done:
    ret
    .size   xorOperation, .-xorOperation

    .section .note.GNU-stack,"",@progbits