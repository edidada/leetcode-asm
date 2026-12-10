# LeetCode 318. Maximum Product of Word Lengths
# int maxProduct(char **words, int wordsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = words, esi = wordsSize
# 为每个单词建立字母位掩码，再两两枚举无公共字母的组合

    .text
    .globl  maxProduct
    .type   maxProduct, @function
maxProduct:
    leaq    mp_mask(%rip), %r10
    leaq    mp_len(%rip), %r11
    xorl    %ecx, %ecx
.Lmp_build:
    cmpl    %esi, %ecx
    jge     .Lmp_build_done
    movq    (%rdi,%rcx,8), %r8
    xorl    %eax, %eax              # 掩码
    xorl    %r9d, %r9d              # 长度
.Lmp_bchars:
    movzbl  (%r8,%r9), %edx
    testb   %dl, %dl
    jz      .Lmp_bdone
    subl    $97, %edx               # - 'a'
    btsl    %edx, %eax
    incl    %r9d
    jmp     .Lmp_bchars
.Lmp_bdone:
    movl    %eax, (%r10,%rcx,4)
    movl    %r9d, (%r11,%rcx,4)
    incl    %ecx
    jmp     .Lmp_build
.Lmp_build_done:
    xorl    %eax, %eax              # best
    xorl    %ecx, %ecx              # i
.Lmp_oi:
    cmpl    %esi, %ecx
    jge     .Lmp_done
    movl    %ecx, %edx
    incl    %edx                    # j
.Lmp_oj:
    cmpl    %esi, %edx
    jge     .Lmp_oni
    movl    (%r10,%rcx,4), %r8d
    movl    (%r10,%rdx,4), %r9d
    andl    %r8d, %r9d
    jnz     .Lmp_ojn                # 有公共字母
    movl    (%r11,%rcx,4), %r8d
    imull   (%r11,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lmp_ojn
    movl    %r8d, %eax
.Lmp_ojn:
    incl    %edx
    jmp     .Lmp_oj
.Lmp_oni:
    incl    %ecx
    jmp     .Lmp_oi
.Lmp_done:
    ret
    .size   maxProduct, .-maxProduct

    .bss
    .align  4
mp_mask:
    .zero   8192
mp_len:
    .zero   8192

    .section .note.GNU-stack,"",@progbits