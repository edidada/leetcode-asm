# LeetCode 476. Number Complement
# int findComplement(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 按位宽构造全 1 掩码，取反后与掩码相与。

    .text
    .globl  findComplement
    .type   findComplement, @function
findComplement:
    movl    %edi, %ecx
    xorl    %edx, %edx
.Lnc_loop:
    testl   %ecx, %ecx
    jz      .Lnc_done
    leal    1(%rdx,%rdx), %edx
    shrl    $1, %ecx
    jmp     .Lnc_loop
.Lnc_done:
    movl    %edi, %eax
    notl    %eax
    andl    %edx, %eax
    ret
    .size   findComplement, .-findComplement

    .section .note.GNU-stack,"",@progbits
