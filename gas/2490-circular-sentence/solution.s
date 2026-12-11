# LeetCode 2490. Circular Sentence
# bool isCircularSentence(char *sentence)
# 每个空格前一个字符必须等于空格后一个字符；首字符必须等于末字符。
#
# System V AMD64 ABI: rdi = sentence, 返回值 eax (0/1)

    .text
    .globl  isCircularSentence
    .type   isCircularSentence, @function
isCircularSentence:
    movzbl  (%rdi), %eax
    movl    %eax, %r8d              # 首字符
    movl    %eax, %r9d              # 最后一个非空格字符
    xorl    %ecx, %ecx

.Lics_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lics_end
    cmpb    $32, %al                # ' '
    je      .Lics_space
    movl    %eax, %r9d
    incl    %ecx
    jmp     .Lics_loop

.Lics_space:
    movzbl  -1(%rdi,%rcx), %edx
    movzbl  1(%rdi,%rcx), %r10d
    cmpl    %r10d, %edx
    jne     .Lics_false
    incl    %ecx
    jmp     .Lics_loop

.Lics_end:
    cmpl    %r9d, %r8d
    jne     .Lics_false
    movl    $1, %eax
    ret

.Lics_false:
    xorl    %eax, %eax
    ret
    .size   isCircularSentence, .-isCircularSentence

    .section .note.GNU-stack,"",@progbits