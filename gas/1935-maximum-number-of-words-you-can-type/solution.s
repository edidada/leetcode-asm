# LeetCode 1935. Maximum Number of Words You Can Type
# int canBeTypedWords(char *text, char *brokenLetters)
# 用 256 字节表标记坏键，逐词检查是否含有坏键。
#
# System V AMD64 ABI: rdi = text, rsi = brokenLetters, 返回值 eax

    .text
    .globl  canBeTypedWords
    .type   canBeTypedWords, @function
canBeTypedWords:
    subq    $256, %rsp
    movq    %rdi, %r9               # text
    movq    %rsp, %r8               # broken 表
    xorl    %eax, %eax
    movl    $64, %ecx
    movq    %r8, %rdi
    cld
    rep stosl                       # 清零 256 字节

.Lcw_fill:
    movzbl  (%rsi), %eax
    testb   %al, %al
    jz      .Lcw_scan
    movb    $1, (%r8,%rax)          # 标记坏键
    incq    %rsi
    jmp     .Lcw_fill

.Lcw_scan:
    xorl    %ecx, %ecx              # 可输入单词数
    movl    $1, %edx                # 当前单词是否干净
.Lcw_loop:
    movzbl  (%r9), %eax
    testb   %al, %al
    jz      .Lcw_end
    cmpb    $32, %al                # ' '
    je      .Lcw_space
    cmpb    $0, (%r8,%rax)
    je      .Lcw_next
    xorl    %edx, %edx              # 出现坏键
.Lcw_next:
    incq    %r9
    jmp     .Lcw_loop

.Lcw_space:
    addl    %edx, %ecx
    movl    $1, %edx
    incq    %r9
    jmp     .Lcw_loop

.Lcw_end:
    addl    %edx, %ecx
    movl    %ecx, %eax
    addq    $256, %rsp
    ret
    .size   canBeTypedWords, .-canBeTypedWords

    .section .note.GNU-stack,"",@progbits