# LeetCode 1754. Largest Merge Of Two Strings
# char *largestMerge(char *word1, char *word2)
# 双指针贪心：比较两个剩余后缀的字典序，取较大后缀的首字符；
# 后缀完全相等时取任意一个即可。结果写入静态缓冲区。
#
# System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 rax

    .text
    .globl  largestMerge
    .type   largestMerge, @function
largestMerge:
    pushq   %rbx
    leaq    largest_merge_buf(%rip), %r8
    xorl    %ecx, %ecx              # i
    xorl    %edx, %edx              # j
    xorl    %r11d, %r11d            # k

.Llm_outer:
    movb    (%rdi,%rcx), %al
    movb    (%rsi,%rdx), %bl
    testb   %al, %al
    jnz     .Llm_have_first
    testb   %bl, %bl
    jz      .Llm_finish
    jmp     .Llm_take_second

.Llm_have_first:
    testb   %bl, %bl
    jz      .Llm_take_first

    # 比较 word1[i..] 与 word2[j..]
    movl    %ecx, %r9d
    movl    %edx, %r10d
.Llm_cmp:
    movb    (%rdi,%r9), %al
    movb    (%rsi,%r10), %bl
    cmpb    %bl, %al
    jne     .Llm_decide
    testb   %al, %al
    jz      .Llm_take_second        # 两后缀完全相同，任取其一
    incl    %r9d
    incl    %r10d
    jmp     .Llm_cmp

.Llm_decide:
    ja      .Llm_take_first
    jmp     .Llm_take_second

.Llm_take_first:
    movb    (%rdi,%rcx), %al
    movb    %al, (%r8,%r11)
    incl    %ecx
    incl    %r11d
    jmp     .Llm_outer

.Llm_take_second:
    movb    (%rsi,%rdx), %bl
    movb    %bl, (%r8,%r11)
    incl    %edx
    incl    %r11d
    jmp     .Llm_outer

.Llm_finish:
    movb    $0, (%r8,%r11)
    movq    %r8, %rax
    popq    %rbx
    ret
    .size   largestMerge, .-largestMerge

    .bss
largest_merge_buf:
    .zero   6010

    .section .note.GNU-stack,"",@progbits