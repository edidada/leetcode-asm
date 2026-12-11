# LeetCode 2486. Append Characters to String to Make Subsequence
# int appendCharacters(char *s, char *t)
# 双指针：尽量在 s 中按顺序匹配 t 的前缀，
# 未能匹配的 t 后缀长度即为答案。
#
# System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

    .text
    .globl  appendCharacters
    .type   appendCharacters, @function
appendCharacters:
    xorl    %eax, %eax              # i，指向 s
    xorl    %ecx, %ecx              # j，指向 t
.Lac_loop:
    movzbl  (%rdi,%rax), %edx
    testb   %dl, %dl
    jz      .Lac_count
    movzbl  (%rsi,%rcx), %r8d
    testb   %r8b, %r8b
    jz      .Lac_count
    cmpb    %r8b, %dl
    jne     .Lac_advance
    incl    %ecx
.Lac_advance:
    incl    %eax
    jmp     .Lac_loop

.Lac_count:
    movl    %ecx, %r9d
.Lac_len:
    cmpb    $0, (%rsi,%r9)
    je      .Lac_ret
    incl    %r9d
    jmp     .Lac_len
.Lac_ret:
    movl    %r9d, %eax
    subl    %ecx, %eax
    ret
    .size   appendCharacters, .-appendCharacters

    .section .note.GNU-stack,"",@progbits