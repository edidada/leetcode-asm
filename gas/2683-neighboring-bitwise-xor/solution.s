# LeetCode 2683. Neighboring Bitwise XOR
# bool doesValidArrayExist(int *derived, int derivedSize)
# 合法数组存在当且仅当所有 derived 元素的异或和为 0。
#
# System V AMD64 ABI: rdi = derived, esi = derivedSize, 返回值 al

    .text
    .globl  doesValidArrayExist
    .type   doesValidArrayExist, @function
doesValidArrayExist:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Ldv_loop:
    cmpl    %esi, %ecx
    jge     .Ldv_done
    xorl    (%rdi,%rcx,4), %eax
    incl    %ecx
    jmp     .Ldv_loop
.Ldv_done:
    testl   %eax, %eax
    sete    %al
    movzbl  %al, %eax
    ret
    .size   doesValidArrayExist, .-doesValidArrayExist

    .section .note.GNU-stack,"",@progbits