# LeetCode 2299. Strong Password Checker II
# bool strongPasswordCheckerII(char *password)
# 检查长度 >= 8，且包含小写、大写、数字、特殊字符，并且没有相邻重复字符。
#
# System V AMD64 ABI: rdi = password, 返回值 eax

    .text
    .globl  strongPasswordCheckerII
    .type   strongPasswordCheckerII, @function
strongPasswordCheckerII:
    xorl    %ecx, %ecx              # 下标 / 长度
    xorl    %r8d, %r8d              # 有小写
    xorl    %r9d, %r9d              # 有大写
    xorl    %r10d, %r10d            # 有数字
    xorl    %r11d, %r11d            # 有特殊字符

.Lspc_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lspc_check_length
    testl   %ecx, %ecx
    jz      .Lspc_classify
    movzbl  -1(%rdi,%rcx), %edx
    cmpb    %dl, %al
    je      .Lspc_false             # 相邻字符相同

.Lspc_classify:
    cmpb    $97, %al                # 'a'
    jb      .Lspc_not_lower
    cmpb    $122, %al               # 'z'
    ja      .Lspc_not_lower
    movl    $1, %r8d
    jmp     .Lspc_next
.Lspc_not_lower:
    cmpb    $65, %al                # 'A'
    jb      .Lspc_not_upper
    cmpb    $90, %al                # 'Z'
    ja      .Lspc_not_upper
    movl    $1, %r9d
    jmp     .Lspc_next
.Lspc_not_upper:
    cmpb    $48, %al                # '0'
    jb      .Lspc_not_digit
    cmpb    $57, %al                # '9'
    ja      .Lspc_not_digit
    movl    $1, %r10d
    jmp     .Lspc_next
.Lspc_not_digit:
    leaq    special_chars(%rip), %rsi
    xorl    %edx, %edx
.Lspc_scan_special:
    cmpb    $0, (%rsi,%rdx)
    je      .Lspc_next              # 不在特殊字符集合中
    cmpb    (%rsi,%rdx), %al
    je      .Lspc_is_special
    incl    %edx
    jmp     .Lspc_scan_special
.Lspc_is_special:
    movl    $1, %r11d

.Lspc_next:
    incl    %ecx
    jmp     .Lspc_loop

.Lspc_check_length:
    cmpl    $8, %ecx
    jl      .Lspc_false
    testl   %r8d, %r8d
    jz      .Lspc_false
    testl   %r9d, %r9d
    jz      .Lspc_false
    testl   %r10d, %r10d
    jz      .Lspc_false
    testl   %r11d, %r11d
    jz      .Lspc_false
    movl    $1, %eax
    ret

.Lspc_false:
    xorl    %eax, %eax
    ret
    .size   strongPasswordCheckerII, .-strongPasswordCheckerII

    .section .rodata
special_chars:
    .asciz  "!@#$%^&*()-+"

    .section .note.GNU-stack,"",@progbits