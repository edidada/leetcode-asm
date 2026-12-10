# LeetCode 345. Reverse Vowels of a String
# char *reverseVowels(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 rax
# 双指针从两端找到元音后交换（orb \$32 统一成小写判断）

    .text
    .globl  reverseVowels
    .type   reverseVowels, @function
reverseVowels:
    xorl    %ecx, %ecx
.Lrv_find_end:
    cmpb    $0, (%rdi,%rcx)
    je      .Lrv_setup
    incl    %ecx
    jmp     .Lrv_find_end
.Lrv_setup:
    decl    %ecx                    # right
    xorl    %edx, %edx              # left
.Lrv_loop:
    cmpl    %ecx, %edx
    jge     .Lrv_done
.Lrv_skip_left:
    cmpl    %ecx, %edx
    jge     .Lrv_done
    movb    (%rdi,%rdx), %al
    movb    %al, %r8b
    orb     $32, %r8b
    cmpb    $97, %r8b               # 'a'
    je      .Lrv_left_ok
    cmpb    $101, %r8b              # 'e'
    je      .Lrv_left_ok
    cmpb    $105, %r8b              # 'i'
    je      .Lrv_left_ok
    cmpb    $111, %r8b              # 'o'
    je      .Lrv_left_ok
    cmpb    $117, %r8b              # 'u'
    je      .Lrv_left_ok
    incl    %edx
    jmp     .Lrv_skip_left
.Lrv_left_ok:
    movb    (%rdi,%rdx), %al
.Lrv_skip_right:
    cmpl    %ecx, %edx
    jge     .Lrv_done
    movb    (%rdi,%rcx), %r8b
    movb    %r8b, %r9b
    orb     $32, %r9b
    cmpb    $97, %r9b
    je      .Lrv_right_ok
    cmpb    $101, %r9b
    je      .Lrv_right_ok
    cmpb    $105, %r9b
    je      .Lrv_right_ok
    cmpb    $111, %r9b
    je      .Lrv_right_ok
    cmpb    $117, %r9b
    je      .Lrv_right_ok
    decl    %ecx
    jmp     .Lrv_skip_right
.Lrv_right_ok:
    movb    %r8b, (%rdi,%rdx)
    movb    %al, (%rdi,%rcx)
    incl    %edx
    decl    %ecx
    jmp     .Lrv_loop
.Lrv_done:
    movq    %rdi, %rax
    ret
    .size   reverseVowels, .-reverseVowels

    .section .note.GNU-stack,"",@progbits