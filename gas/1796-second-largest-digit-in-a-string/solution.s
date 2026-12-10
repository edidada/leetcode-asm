# LeetCode 1796. Second Largest Digit in a String
# int secondHighest(char *s)
# 扫描字符串中的数字字符，维护最大的两个不同数字。
#
# System V AMD64 ABI: rdi = s, 返回值 eax；不存在时返回 -1

    .text
    .globl  secondHighest
    .type   secondHighest, @function
secondHighest:
    movl    $-1, %r8d               # 最大数字
    movl    $-1, %r9d               # 第二大数字

.Lsh_loop:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Lsh_done
    cmpb    $48, %al                # '0'
    jb      .Lsh_next
    cmpb    $57, %al                # '9'
    ja      .Lsh_next

    subb    $48, %al
    movzbl  %al, %eax
    cmpl    %r8d, %eax
    jg      .Lsh_new_max
    cmpl    %r8d, %eax
    je      .Lsh_next               # 重复的最大值不改变结果
    cmpl    %r9d, %eax
    jle     .Lsh_next
    movl    %eax, %r9d
    jmp     .Lsh_next

.Lsh_new_max:
    movl    %r8d, %r9d
    movl    %eax, %r8d

.Lsh_next:
    incq    %rdi
    jmp     .Lsh_loop

.Lsh_done:
    movl    %r9d, %eax
    ret
    .size   secondHighest, .-secondHighest

    .section .note.GNU-stack,"",@progbits