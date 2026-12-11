# LeetCode 2710. Remove Trailing Zeros From a String
# char *removeTrailingZeros(char *num)
# 原地处理：找到字符串长度，不断把末尾的 '0' 改成 '\0'。
#
# System V AMD64 ABI: rdi = num, 返回值 rax = num

    .text
    .globl  removeTrailingZeros
    .type   removeTrailingZeros, @function
removeTrailingZeros:
    movq    %rdi, %rax
    xorl    %ecx, %ecx
.Lrtz_length:
    cmpb    $0, (%rdi,%rcx)
    je      .Lrtz_truncate
    incl    %ecx
    jmp     .Lrtz_length

.Lrtz_truncate:
    cmpl    $1, %ecx                # 至少保留一个字符
    jle     .Lrtz_done
    cmpb    $48, -1(%rdi,%rcx)      # '0'
    jne     .Lrtz_done
    decl    %ecx
    movb    $0, (%rdi,%rcx)
    jmp     .Lrtz_truncate

.Lrtz_done:
    ret
    .size   removeTrailingZeros, .-removeTrailingZeros

    .section .note.GNU-stack,"",@progbits