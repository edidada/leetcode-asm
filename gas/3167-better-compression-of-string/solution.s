# LeetCode 3167. Better Compression of String
# char *betterCompression(char *compressed)
# 解析每个「字母 + 数字」段，累加 26 个字母的计数，再按字母序输出。
#
# System V AMD64 ABI: rdi = compressed, 返回值 rax

    .text
    .globl  betterCompression
    .type   betterCompression, @function
betterCompression:
    leaq    bc_counts(%rip), %r8
    xorl    %eax, %eax
.Lbc_zero:
    movl    $0, (%r8,%rax,4)
    incl    %eax
    cmpl    $26, %eax
    jl      .Lbc_zero

.Lbc_parse:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lbc_build
    subl    $97, %eax               # 'a'
    incq    %rdi
    xorl    %ecx, %ecx              # count
.Lbc_digits:
    movzbl  (%rdi), %edx
    cmpb    $48, %dl                # '0'
    jb      .Lbc_store
    cmpb    $57, %dl                # '9'
    ja      .Lbc_store
    imull   $10, %ecx
    subl    $48, %edx
    addl    %edx, %ecx
    incq    %rdi
    jmp     .Lbc_digits
.Lbc_store:
    addl    %ecx, (%r8,%rax,4)
    jmp     .Lbc_parse

.Lbc_build:
    leaq    bc_out(%rip), %r9
    xorl    %edx, %edx              # output index
    xorl    %ecx, %ecx              # letter index
.Lbc_loop:
    cmpl    $26, %ecx
    jge     .Lbc_done
    movl    (%r8,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lbc_next
    leal    97(%rcx), %r10d         # 'a' + letter
    movb    %r10b, (%r9,%rdx)
    incl    %edx

    # 写十进制计数
    leaq    (%r9,%rdx), %r11
    movl    %eax, %r10d
    xorl    %esi, %esi              # digit count
.Lbc_digit_loop:
    xorl    %edx, %edx
    movl    %r10d, %eax
    movl    $10, %r10d
    divl    %r10d
    addb    $48, %dl                # '0'
    pushq   %rdx
    incl    %esi
    movl    %eax, %r10d
    testl   %r10d, %r10d
    jnz     .Lbc_digit_loop
.Lbc_write_digits:
    popq    %rdx
    movb    %dl, (%r11)
    incq    %r11
    decl    %esi
    jnz     .Lbc_write_digits
    movq    %r11, %rdx
    subq    %r9, %rdx
.Lbc_next:
    incl    %ecx
    jmp     .Lbc_loop

.Lbc_done:
    movb    $0, (%r9,%rdx)
    movq    %r9, %rax
    ret
    .size   betterCompression, .-betterCompression

    .bss
    .align  4
bc_counts:
    .zero   104
bc_out:
    .zero   1024

    .section .note.GNU-stack,"",@progbits