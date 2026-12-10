# LeetCode 1323. Maximum 69 Number
# int maximum69Number(int num)
# 把最高位的 6 改成 9 即可得到最大值；若没有 6，直接返回原数。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  maximum69Number
    .type   maximum69Number, @function
maximum69Number:
    subq    $16, %rsp
    movl    %edi, %eax
    xorl    %ecx, %ecx              # 位数
.Lm6_digits:
    xorl    %edx, %edx
    movl    $10, %r8d
    divl    %r8d
    movb    %dl, (%rsp,%rcx)        # 最低位存在下标 0
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lm6_digits

    movl    %ecx, %r11d             # 位数
    xorl    %ecx, %ecx              # 从低位开始扫描
    movl    $1, %r9d                # place = 10^i
    xorl    %r10d, %r10d            # 需要增加的值
.Lm6_scan:
    cmpl    %r11d, %ecx
    jge     .Lm6_apply
    movzbl  (%rsp,%rcx), %eax
    cmpl    $6, %eax
    jne     .Lm6_next
    leal    (%r9,%r9,2), %r10d      # 3 * place
.Lm6_next:
    imull   $10, %r9d, %r9d
    incl    %ecx
    jmp     .Lm6_scan

.Lm6_apply:
    movl    %edi, %eax
    addl    %r10d, %eax             # 最后一次记录的是最高位的 6
    addq    $16, %rsp
    ret
    .size   maximum69Number, .-maximum69Number

    .section .note.GNU-stack,"",@progbits