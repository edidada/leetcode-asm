# LeetCode 1456. Maximum Number of Vowels in a Substring of Given Length
# int maxVowels(char *s, int k)
# 滑动窗口维护长度为 k 的子串中元音的数量，取最大值。
#
# System V AMD64 ABI: rdi = s, esi = k
# 元音位掩码：a,e,i,o,u 对应 (c - 'a') 的位 0,4,8,14,20。

    .text
    .globl  maxVowels
    .type   maxVowels, @function
maxVowels:
    movl    $0x104111, %r10d        # 元音位掩码
    xorl    %eax, %eax              # 当前窗口元音数
    xorl    %r9d, %r9d              # 最大值
    xorl    %ecx, %ecx              # 下标
.Lmv_init:
    cmpl    %esi, %ecx
    jge     .Lmv_init_done
    movzbl  (%rdi,%rcx), %r8d
    subl    $97, %r8d               # 'a'
    cmpl    $20, %r8d
    ja      .Lmv_init_next
    btl     %r8d, %r10d
    jnc     .Lmv_init_next
    incl    %eax
.Lmv_init_next:
    incl    %ecx
    jmp     .Lmv_init

.Lmv_init_done:
    movl    %eax, %r9d
    movl    %esi, %ecx              # 从第 k 个字符开始滑动
.Lmv_slide:
    movzbl  (%rdi,%rcx), %r8d
    testb   %r8b, %r8b
    jz      .Lmv_done
    movl    %ecx, %r11d
    subl    %esi, %r11d             # i - k，移出窗口
    movzbl  (%rdi,%r11), %r8d
    subl    $97, %r8d
    cmpl    $20, %r8d
    ja      .Lmv_add
    btl     %r8d, %r10d
    jnc     .Lmv_add
    decl    %eax
.Lmv_add:
    movzbl  (%rdi,%rcx), %r8d
    subl    $97, %r8d
    cmpl    $20, %r8d
    ja      .Lmv_after_add
    btl     %r8d, %r10d
    jnc     .Lmv_after_add
    incl    %eax
.Lmv_after_add:
    cmpl    %r9d, %eax
    jle     .Lmv_slide_next
    movl    %eax, %r9d
.Lmv_slide_next:
    incl    %ecx
    jmp     .Lmv_slide

.Lmv_done:
    movl    %r9d, %eax
    ret
    .size   maxVowels, .-maxVowels

    .section .note.GNU-stack,"",@progbits