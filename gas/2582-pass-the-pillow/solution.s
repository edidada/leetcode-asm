# LeetCode 2582. Pass the Pillow
# int passThePillow(int n, int time)
# 一个完整往返周期为 2*(n-1)。取余后判断处于正向还是反向。
#
# System V AMD64 ABI: edi = n, esi = time, 返回值 eax

    .text
    .globl  passThePillow
    .type   passThePillow, @function
passThePillow:
    movl    $1, %eax
    cmpl    $1, %edi
    je      .Lpp_done

    leal    -1(%rdi), %r8d
    addl    %r8d, %r8d              # cycle = 2 * (n - 1)
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %r8d                    # edx = time % cycle
    movl    %edx, %ecx

    cmpl    %edi, %ecx
    jl      .Lpp_forward
    movl    %r8d, %eax
    subl    %ecx, %eax
    incl    %eax
    ret

.Lpp_forward:
    leal    1(%rcx), %eax
.Lpp_done:
    ret
    .size   passThePillow, .-passThePillow

    .section .note.GNU-stack,"",@progbits