# LeetCode 2716. Minimize String Length
# int minimizedStringLength(char *s)
# 统计出现过的不同字符数量。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minimizedStringLength
    .type   minimizedStringLength, @function
minimizedStringLength:
    leaq    minimized_seen(%rip), %r8
    xorl    %ecx, %ecx
.Lmsl_zero:
    cmpl    $256, %ecx
    jge     .Lmsl_start
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lmsl_zero

.Lmsl_start:
    xorl    %eax, %eax              # 不同字符数
.Lmsl_loop:
    movzbl  (%rdi), %ecx
    testb   %cl, %cl
    jz      .Lmsl_done
    movzbl  %cl, %edx
    cmpb    $0, (%r8,%rdx)
    jne     .Lmsl_skip
    movb    $1, (%r8,%rdx)
    incl    %eax
.Lmsl_skip:
    incq    %rdi
    jmp     .Lmsl_loop

.Lmsl_done:
    ret
    .size   minimizedStringLength, .-minimizedStringLength

    .bss
minimized_seen:
    .zero   256

    .section .note.GNU-stack,"",@progbits