# LeetCode 125. Valid Palindrome
# bool isPalindromeString(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 al
# 双指针跳过非字母数字并统一小写后比较（加 String 后缀与第 9 题区分）

    .text
    .globl  isPalindromeString
    .type   isPalindromeString, @function
isPalindromeString:
    xorl    %ecx, %ecx              # left
    xorl    %edx, %edx              # right = strlen(s)
.Lvp_find_end:
    cmpb    $0, (%rdi,%rdx)
    je      .Lvp_scan
    incl    %edx
    jmp     .Lvp_find_end
.Lvp_scan:
    decl    %edx
.Lvp_loop:
    cmpl    %edx, %ecx
    jge     .Lvp_true
.Lvp_skip_left:
    cmpl    %edx, %ecx
    jg      .Lvp_true
    movb    (%rdi,%rcx), %al
    cmpb    $48, %al                # '0'
    jb      .Lvp_left_upper
    cmpb    $57, %al                # '9'
    jbe     .Lvp_left_ok
.Lvp_left_upper:
    cmpb    $65, %al                # 'A'
    jb      .Lvp_left_lower
    cmpb    $90, %al                # 'Z'
    jbe     .Lvp_left_to_lower
.Lvp_left_lower:
    cmpb    $97, %al                # 'a'
    jb      .Lvp_left_skip
    cmpb    $122, %al               # 'z'
    jbe     .Lvp_left_ok
.Lvp_left_skip:
    incl    %ecx
    jmp     .Lvp_skip_left
.Lvp_left_to_lower:
    addb    $32, %al
    jmp     .Lvp_left_ok
.Lvp_left_ok:
    movb    (%rdi,%rdx), %r8b
.Lvp_right_upper:
    cmpb    $48, %r8b
    jb      .Lvp_right_upper_check
    cmpb    $57, %r8b
    jbe     .Lvp_right_ok
.Lvp_right_upper_check:
    cmpb    $65, %r8b
    jb      .Lvp_right_lower
    cmpb    $90, %r8b
    jbe     .Lvp_right_to_lower
.Lvp_right_lower:
    cmpb    $97, %r8b
    jb      .Lvp_right_skip
    cmpb    $122, %r8b
    jbe     .Lvp_right_ok
.Lvp_right_skip:
    decl    %edx
    jmp     .Lvp_skip_left
.Lvp_right_to_lower:
    addb    $32, %r8b
    jmp     .Lvp_right_ok
.Lvp_right_ok:
    cmpb    %r8b, %al
    jne     .Lvp_false
    incl    %ecx
    decl    %edx
    jmp     .Lvp_loop
.Lvp_true:
    movl    $1, %eax
    ret
.Lvp_false:
    xorl    %eax, %eax
    ret
    .size   isPalindromeString, .-isPalindromeString

    .section .note.GNU-stack,"",@progbits