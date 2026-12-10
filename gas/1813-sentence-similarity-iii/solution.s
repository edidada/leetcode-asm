# LeetCode 1813. Sentence Similarity III
# bool areSentencesSimilar(char *sentence1, char *sentence2)
# 把两个句子拆成单词，比较相同的前缀单词数和后缀单词数；
# 若前缀数加后缀数不小于较短句子的单词数，则相似。
#
# System V AMD64 ABI: rdi = sentence1, rsi = sentence2, 返回值 al

    .text
    .globl  areSentencesSimilar
    .type   areSentencesSimilar, @function
areSentencesSimilar:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $6144, %rsp             # 单词起始指针 + 长度数组

    movq    %rdi, %rbx              # sentence1
    movq    %rsi, %r12              # sentence2

    movq    %rbx, %rdi
    movq    %rsp, %rsi              # starts1
    leaq    4096(%rsp), %rdx        # lens1
    call    .Lsplit_words
    movl    %eax, %r13d             # n1

    movq    %r12, %rdi
    leaq    2048(%rsp), %rsi        # starts2
    leaq    5120(%rsp), %rdx        # lens2
    call    .Lsplit_words
    movl    %eax, %r14d             # n2

    xorl    %r15d, %r15d            # 已匹配的前缀单词数
.Lss_prefix:
    cmpl    %r13d, %r15d
    jge     .Lss_true               # sentence1 被前缀完全消耗
    cmpl    %r14d, %r15d
    jge     .Lss_true               # sentence2 被前缀完全消耗

    movq    (%rsp,%r15,8), %rax
    movl    4096(%rsp,%r15,4), %r10d
    movq    2048(%rsp,%r15,8), %rdx
    movl    5120(%rsp,%r15,4), %r11d
    cmpl    %r11d, %r10d
    jne     .Lss_suffix_setup

    xorl    %r8d, %r8d
.Lss_cmp_bytes:
    cmpl    %r10d, %r8d
    jge     .Lss_prefix_ok
    movb    (%rax,%r8), %cl
    cmpb    (%rdx,%r8), %cl
    jne     .Lss_suffix_setup
    incl    %r8d
    jmp     .Lss_cmp_bytes

.Lss_prefix_ok:
    incl    %r15d
    jmp     .Lss_prefix

.Lss_suffix_setup:
    xorl    %r8d, %r8d              # 已匹配的后缀单词数
.Lss_suffix:
    movl    %r13d, %eax
    subl    %r8d, %eax
    decl    %eax                    # i1 = n1 - 1 - s
    movl    %r14d, %ecx
    subl    %r8d, %ecx
    decl    %ecx                    # i2 = n2 - 1 - s
    cmpl    %r15d, %eax
    jl      .Lss_check              # 不能与前缀重叠
    cmpl    %r15d, %ecx
    jl      .Lss_check

    movq    (%rsp,%rax,8), %r9
    movl    4096(%rsp,%rax,4), %r10d
    movq    2048(%rsp,%rcx,8), %r11
    movl    5120(%rsp,%rcx,4), %edx
    cmpl    %edx, %r10d
    jne     .Lss_check

    xorl    %eax, %eax
.Lss_cmp2:
    cmpl    %r10d, %eax
    jge     .Lss_suffix_ok
    movb    (%r9,%rax), %cl
    cmpb    (%r11,%rax), %cl
    jne     .Lss_check
    incl    %eax
    jmp     .Lss_cmp2

.Lss_suffix_ok:
    incl    %r8d
    jmp     .Lss_suffix

.Lss_check:
    movl    %r13d, %eax
    cmpl    %r14d, %eax
    jle     .Lss_min_ok
    movl    %r14d, %eax
.Lss_min_ok:
    movl    %r15d, %ecx
    addl    %r8d, %ecx
    cmpl    %eax, %ecx
    jge     .Lss_true

    xorl    %eax, %eax
    jmp     .Lss_ret

.Lss_true:
    movl    $1, %eax

.Lss_ret:
    addq    $6144, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   areSentencesSimilar, .-areSentencesSimilar

# int split_words(char *s, char **starts, int *lens)
# 按单个空格拆分，返回单词数。
.Lsplit_words:
    xorl    %ecx, %ecx              # 单词数
    movq    %rdi, %r8
.Lsw_loop:
    cmpb    $0, (%r8)
    je      .Lsw_done
    movq    %r8, (%rsi,%rcx,8)
    xorl    %r9d, %r9d              # 当前单词长度
.Lsw_scan:
    movb    (%r8), %al
    testb   %al, %al
    jz      .Lsw_end_word
    cmpb    $32, %al
    je      .Lsw_end_word
    incq    %r8
    incl    %r9d
    jmp     .Lsw_scan
.Lsw_end_word:
    movl    %r9d, (%rdx,%rcx,4)
    incl    %ecx
    cmpb    $0, (%r8)
    je      .Lsw_done
    incq    %r8                     # 跳过空格
    jmp     .Lsw_loop
.Lsw_done:
    movl    %ecx, %eax
    ret

    .section .note.GNU-stack,"",@progbits