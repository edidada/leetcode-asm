# LeetCode 917. Reverse Only Letters
# char *reverseOnlyLetters(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 rax
# 双指针只交换英文字母，跳过其他字符

    .text
    .globl  reverseOnlyLetters
    .type   reverseOnlyLetters, @function
reverseOnlyLetters:
    movq    %rdi, %rax
    xorl    %ecx, %ecx
.Lrol_find_end:
    cmpb    $0, (%rdi,%rcx)
    je      .Lrol_setup
    incl    %ecx
    jmp     .Lrol_find_end
.Lrol_setup:
    decl    %ecx                    # right
    xorl    %edx, %edx              # left
.Lrol_loop:
    cmpl    %ecx, %edx
    jge     .Lrol_done
.Lrol_skip_left:
    cmpl    %ecx, %edx
    jge     .Lrol_done
    movb    (%rdi,%rdx), %r8b
    cmpb    $65, %r8b               # 'A'
    jb      .Lrol_left_skip
    cmpb    $90, %r8b               # 'Z'
    jbe     .Lrol_left_ok
    cmpb    $97, %r8b               # 'a'
    jb      .Lrol_left_skip
    cmpb    $122, %r8b              # 'z'
    jbe     .Lrol_left_ok
.Lrol_left_skip:
    incl    %edx
    jmp     .Lrol_skip_left
.Lrol_left_ok:
    movb    (%rdi,%rdx), %r8b
.Lrol_skip_right:
    cmpl    %ecx, %edx
    jge     .Lrol_done
    movb    (%rdi,%rcx), %r9b
    cmpb    $65, %r9b
    jb      .Lrol_right_skip
    cmpb    $90, %r9b
    jbe     .Lrol_right_ok
    cmpb    $97, %r9b
    jb      .Lrol_right_skip
    cmpb    $122, %r9b
    jbe     .Lrol_right_ok
.Lrol_right_skip:
    decl    %ecx
    jmp     .Lrol_skip_right
.Lrol_right_ok:
    movb    %r9b, (%rdi,%rdx)
    movb    %r8b, (%rdi,%rcx)
    incl    %edx
    decl    %ecx
    jmp     .Lrol_loop
.Lrol_done:
    ret
    .size   reverseOnlyLetters, .-reverseOnlyLetters

    .section .note.GNU-stack,"",@progbits