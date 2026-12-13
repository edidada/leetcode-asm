# LeetCode 507. Perfect Number
# bool checkPerfectNumber(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 枚举到 sqrt(num) 成对累加真因子，最后与 num 比较。

    .text
    .globl  checkPerfectNumber
    .type   checkPerfectNumber, @function
checkPerfectNumber:
    cmpl    $1, %edi
    jle     .Lpn_no
    movl    %edi, %r8d
    movl    $1, %r10d
    movl    $2, %ecx
.Lpn_loop:
    movl    %ecx, %eax
    imull   %ecx, %eax
    cmpl    %r8d, %eax
    jg      .Lpn_done
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lpn_next
    addl    %ecx, %r10d
    cmpl    %ecx, %eax
    je      .Lpn_next
    addl    %eax, %r10d
.Lpn_next:
    incl    %ecx
    jmp     .Lpn_loop
.Lpn_done:
    xorl    %eax, %eax
    cmpl    %r8d, %r10d
    jne     .Lpn_ret
    movl    $1, %eax
.Lpn_ret:
    ret
.Lpn_no:
    xorl    %eax, %eax
    ret
    .size   checkPerfectNumber, .-checkPerfectNumber

    .section .note.GNU-stack,"",@progbits
