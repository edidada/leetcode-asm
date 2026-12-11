# LeetCode 2405. Optimal Partition of String
# int partitionString(char *s)
# 贪心切分：用 26 位掩码记录当前子串字符，遇到重复字符就新开一段。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  partitionString
    .type   partitionString, @function
partitionString:
    xorl    %eax, %eax
    cmpb    $0, (%rdi)
    je      .Lps_ret

    movl    $1, %eax                # 至少一段
    xorl    %edx, %edx              # 当前段的字符掩码
.Lps_loop:
    movzbl  (%rdi), %ecx
    testb   %cl, %cl
    jz      .Lps_ret
    subl    $97, %ecx               # 'a'
    btl     %ecx, %edx
    jc      .Lps_duplicate
    btsl    %ecx, %edx
    jmp     .Lps_next
.Lps_duplicate:
    incl    %eax                    # 开启新的一段
    xorl    %edx, %edx
    btsl    %ecx, %edx
.Lps_next:
    incq    %rdi
    jmp     .Lps_loop
.Lps_ret:
    ret
    .size   partitionString, .-partitionString

    .section .note.GNU-stack,"",@progbits