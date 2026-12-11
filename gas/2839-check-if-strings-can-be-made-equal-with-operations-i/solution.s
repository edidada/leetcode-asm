# LeetCode 2839. Check if Strings Can be Made Equal With Operations I
# bool canBeEqualStrings(char *s1, char *s2)
# 操作只能交换下标 i 与 i+2，因此偶数位之间、奇数位之间可以任意重排。
# 只要 s1 与 s2 的偶数位字符集合相同、奇数位字符集合也相同即可。
# 字符串长度固定为 4，直接排序比较两组字符。
#
# System V AMD64 ABI: rdi = s1, rsi = s2, 返回值 eax = 0/1

    .text
    .globl  canBeEqualStrings
    .type   canBeEqualStrings, @function
canBeEqualStrings:
    # 偶数位 s1[0], s1[2]
    movzbl  (%rdi), %eax
    movzbl  2(%rdi), %ecx
    cmpl    %ecx, %eax
    jle     .Le1_ok
    xchgl   %ecx, %eax
.Le1_ok:
    # 偶数位 s2[0], s2[2]
    movzbl  (%rsi), %edx
    movzbl  2(%rsi), %r8d
    cmpl    %r8d, %edx
    jle     .Le2_ok
    xchgl   %r8d, %edx
.Le2_ok:
    cmpl    %edx, %eax
    jne     .Lcbe_no
    cmpl    %r8d, %ecx
    jne     .Lcbe_no

    # 奇数位 s1[1], s1[3]
    movzbl  1(%rdi), %eax
    movzbl  3(%rdi), %ecx
    cmpl    %ecx, %eax
    jle     .Lo1_ok
    xchgl   %ecx, %eax
.Lo1_ok:
    # 奇数位 s2[1], s2[3]
    movzbl  1(%rsi), %edx
    movzbl  3(%rsi), %r8d
    cmpl    %r8d, %edx
    jle     .Lo2_ok
    xchgl   %r8d, %edx
.Lo2_ok:
    cmpl    %edx, %eax
    jne     .Lcbe_no
    cmpl    %r8d, %ecx
    jne     .Lcbe_no

    movl    $1, %eax
    ret

.Lcbe_no:
    xorl    %eax, %eax
    ret
    .size   canBeEqualStrings, .-canBeEqualStrings

    .section .note.GNU-stack,"",@progbits