# LeetCode 1880. Check if Word Equals Summation of Two Words
# bool isSumEqual(char *firstWord, char *secondWord, char *targetWord)
# 把每个单词按 a=0, b=1, ..., z=25 转成十进制数，判断两数之和是否等于目标数。
#
# System V AMD64 ABI: rdi = firstWord, rsi = secondWord, rdx = targetWord,
#                     返回值 eax = 0/1

# 将参数字符串转成数值，结果放在 eax，指针前进到字符串末尾。
.macro WORD_VALUE reg
    xorl    %eax, %eax
9:
    movb    (\reg), %cl
    testb   %cl, %cl
    jz      8f
    imull   $10, %eax, %eax
    subb    $97, %cl                # 'a'
    movzbl  %cl, %ecx
    addl    %ecx, %eax
    incq    \reg
    jmp     9b
8:
.endm

    .text
    .globl  isSumEqual
    .type   isSumEqual, @function
isSumEqual:
    WORD_VALUE %rdi
    movl    %eax, %r8d              # firstWord 的数值
    WORD_VALUE %rsi
    addl    %eax, %r8d              # firstWord + secondWord
    WORD_VALUE %rdx
    cmpl    %eax, %r8d
    sete    %al
    movzbl  %al, %eax
    ret
    .size   isSumEqual, .-isSumEqual

    .section .note.GNU-stack,"",@progbits