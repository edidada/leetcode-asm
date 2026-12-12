# LeetCode 824. Goat Latin
# char *toGoatLatin(char *sentence)
# 逐词转换：元音开头直接保留，辅音开头把首字母搬到词尾；再补 "ma" 与 i 个 'a'。
#
# System V AMD64 ABI: rdi = sentence, 返回值 rax

    .text
    .globl  toGoatLatin
    .type   toGoatLatin, @function
toGoatLatin:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # 输入
    leaq    gl_out(%rip), %rbx      # 输出
    xorl    %r15d, %r15d            # 输出长度
    movl    $1, %r14d               # 第几个单词
    xorl    %ecx, %ecx              # 输入下标
.Lgl_words:
    cmpb    $0, (%r12,%rcx)
    je      .Lgl_finish
    # 空白：原样保留一个空格
    cmpb    $32, (%r12,%rcx)
    jne     .Lgl_word
    movslq  %r15d, %rax
    movb    $32, (%rbx,%rax)
    incl    %r15d
    incl    %ecx
    jmp     .Lgl_words
.Lgl_word:
    movl    %ecx, %r13d             # 词首下标
    # 找到词尾
.Lgl_findend:
    movzbl  (%r12,%rcx), %eax
    testl   %eax, %eax
    jz      .Lgl_emit
    cmpl    $32, %eax
    je      .Lgl_emit
    incl    %ecx
    jmp     .Lgl_findend
.Lgl_emit:
    # 判断首字母是否元音
    movzbl  (%r12,%r13), %eax
    orl     $32, %eax               # 统一小写比较
    cmpl    $97, %eax               # 'a'
    je      .Lgl_vowel
    cmpl    $101, %eax              # 'e'
    je      .Lgl_vowel
    cmpl    $105, %eax              # 'i'
    je      .Lgl_vowel
    cmpl    $111, %eax              # 'o'
    je      .Lgl_vowel
    cmpl    $117, %eax              # 'u'
    je      .Lgl_vowel
    # 辅音：先写首字母之后的字符
    leal    1(%r13), %r8d
.Lgl_ccopy:
    cmpl    %ecx, %r8d
    jge     .Lgl_ctail
    movslq  %r15d, %rax
    movslq  %r8d, %rdx
    movb    (%r12,%rdx), %r9b
    movb    %r9b, (%rbx,%rax)
    incl    %r15d
    incl    %r8d
    jmp     .Lgl_ccopy
.Lgl_ctail:
    movslq  %r15d, %rax
    movslq  %r13d, %rdx
    movb    (%r12,%rdx), %r9b
    movb    %r9b, (%rbx,%rax)
    incl    %r15d
    jmp     .Lgl_suffix
.Lgl_vowel:
    movl    %r13d, %r8d
.Lgl_vcopy:
    cmpl    %ecx, %r8d
    jge     .Lgl_suffix
    movslq  %r15d, %rax
    movslq  %r8d, %rdx
    movb    (%r12,%rdx), %r9b
    movb    %r9b, (%rbx,%rax)
    incl    %r15d
    incl    %r8d
    jmp     .Lgl_vcopy
.Lgl_suffix:
    movslq  %r15d, %rax
    movb    $109, (%rbx,%rax)       # 'm'
    movb    $97, 1(%rbx,%rax)       # 'a'
    addl    $2, %r15d
    xorl    %r8d, %r8d
.Lgl_aloop:
    cmpl    %r14d, %r8d
    jge     .Lgl_anext
    movslq  %r15d, %rax
    movb    $97, (%rbx,%rax)
    incl    %r15d
    incl    %r8d
    jmp     .Lgl_aloop
.Lgl_anext:
    incl    %r14d
    jmp     .Lgl_words
.Lgl_finish:
    movslq  %r15d, %rax
    movb    $0, (%rbx,%rax)
    movq    %rbx, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   toGoatLatin, .-toGoatLatin

    .bss
    .align  8
gl_out:
    .zero   4005

    .section .note.GNU-stack,"",@progbits
