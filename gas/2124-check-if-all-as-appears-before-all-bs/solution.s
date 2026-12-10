# LeetCode 2124. Check if All A's Appears Before All B's
# bool checkString(char *s)
# 扫描字符串，一旦遇到过 b，之后再出现 a 就不合法。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  checkString
    .type   checkString, @function
checkString:
    xorl    %ecx, %ecx              # 下标
    xorl    %edx, %edx              # 是否已经出现 b

.Lcs_loop:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lcs_true
    cmpb    $98, %al                # 'b'
    jne     .Lcs_check_a
    movl    $1, %edx
    jmp     .Lcs_next
.Lcs_check_a:
    cmpb    $97, %al                # 'a'
    jne     .Lcs_next
    testl   %edx, %edx
    jnz     .Lcs_false              # b 之后又出现 a
.Lcs_next:
    incl    %ecx
    jmp     .Lcs_loop

.Lcs_true:
    movl    $1, %eax
    ret
.Lcs_false:
    xorl    %eax, %eax
    ret
    .size   checkString, .-checkString

    .section .note.GNU-stack,"",@progbits