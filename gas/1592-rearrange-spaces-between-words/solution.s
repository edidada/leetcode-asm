# LeetCode 1592. Rearrange Spaces Between Words
# char *reorderSpaces(char *text)
# 统计空格数与单词数，把空格尽量平均地分配到单词之间，多余的空格放到末尾。
#
# System V AMD64 ABI: rdi = text, 返回值 rax = 结果字符串

    .text
    .globl  reorderSpaces
    .type   reorderSpaces, @function
reorderSpaces:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    leaq    reorder_buffer(%rip), %rsi

    # 统计空格与单词
    xorl    %r8d, %r8d              # 空格数
    xorl    %r9d, %r9d              # 单词数
    xorl    %ecx, %ecx
    movl    $1, %r10d               # 上一个字符是空格/开头
.Lro_count:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lro_build
    cmpb    $32, %al
    jne     .Lro_nonspace
    incl    %r8d
    movl    $1, %r10d
    jmp     .Lro_count_next
.Lro_nonspace:
    testl   %r10d, %r10d
    jz      .Lro_count_next
    incl    %r9d
    xorl    %r10d, %r10d
.Lro_count_next:
    incl    %ecx
    jmp     .Lro_count

.Lro_build:
    testl   %r9d, %r9d
    jz      .Lro_empty
    movl    %r9d, %r11d
    decl    %r11d                   # 单词间隙数
    testl   %r11d, %r11d
    jz      .Lro_single
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %r11d
    movl    %eax, %ebx              # 每个间隙的空格数
    movl    %edx, %r12d             # 末尾多余空格数
    jmp     .Lro_copy_start
.Lro_single:
    xorl    %ebx, %ebx
    movl    %r8d, %r12d

.Lro_copy_start:
    xorl    %r10d, %r10d            # 输出位置
    xorl    %r13d, %r13d            # 已输出单词数
.Lro_copy_loop:
.Lro_skip:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lro_tail
    cmpb    $32, %al
    jne     .Lro_word
    incq    %rdi
    jmp     .Lro_skip
.Lro_word:
    testl   %r13d, %r13d
    jz      .Lro_emit_chars
    movl    %ebx, %ecx
.Lro_sep:
    testl   %ecx, %ecx
    jz      .Lro_emit_chars
    movb    $32, (%rsi,%r10)
    incl    %r10d
    decl    %ecx
    jmp     .Lro_sep
.Lro_emit_chars:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lro_word_done
    cmpb    $32, %al
    je      .Lro_word_done
    movb    %al, (%rsi,%r10)
    incl    %r10d
    incq    %rdi
    jmp     .Lro_emit_chars
.Lro_word_done:
    incl    %r13d
    jmp     .Lro_copy_loop
.Lro_tail:
    movl    %r12d, %ecx
.Lro_tail_loop:
    testl   %ecx, %ecx
    jz      .Lro_terminate
    movb    $32, (%rsi,%r10)
    incl    %r10d
    decl    %ecx
    jmp     .Lro_tail_loop
.Lro_terminate:
    movb    $0, (%rsi,%r10)
    movq    %rsi, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lro_empty:
    movb    $0, (%rsi)
    movq    %rsi, %rax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   reorderSpaces, .-reorderSpaces

    .bss
reorder_buffer:
    .zero   512

    .section .note.GNU-stack,"",@progbits