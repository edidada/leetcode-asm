# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3775. Reverse Words With Same Vowel Count
    # char *reverseWords(char *s)
    # 统计第一个单词的元音数，后续单词元音数相同就原地反转。
    #
    # System V AMD64 ABI: rdi = s
    .bss
words_buf:
    .zero 100005 * 1
    .text
    # edi = 字符，返回 eax = 1 表示元音
is_vowel:
    xorl %eax, %eax
    cmpl $97, %edi
    je .Lis_vowelyes
    cmpl $101, %edi
    je .Lis_vowelyes
    cmpl $105, %edi
    je .Lis_vowelyes
    cmpl $111, %edi
    je .Lis_vowelyes
    cmpl $117, %edi
    je .Lis_vowelyes
    ret
.Lis_vowelyes:
    movl $1, %eax
    ret
    .globl reverseWords
reverseWords:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    leaq words_buf(%rip), %rbx
    xorl %ecx, %ecx
.LreverseWordscopy:
    movb (%rdi,%rcx,1), %al
    movb %al, (%rbx,%rcx,1)
    testb %al, %al
    jz .LreverseWordscopied
    incl %ecx
    jmp .LreverseWordscopy
.LreverseWordscopied:
    xorl %r12d, %r12d  # 首词元音数
    xorl %ecx, %ecx
.LreverseWordsfirst:
    movzbl (%rbx,%rcx,1), %eax
    testl %eax, %eax
    jz .LreverseWordsfin
    cmpl $32, %eax
    je .LreverseWordsskip_space
    movl %eax, %edi
    call is_vowel
    addl %eax, %r12d
    incl %ecx
    jmp .LreverseWordsfirst
.LreverseWordsskip_space:
    incl %ecx
.LreverseWordsnext_word:
    cmpb $0, (%rbx,%rcx,1)
    je .LreverseWordsfin
    movl %ecx, %r13d  # 单词起点
    xorl %r14d, %r14d  # 该词元音数
.LreverseWordscnt:
    movzbl (%rbx,%rcx,1), %eax
    testl %eax, %eax
    jz .LreverseWordsword_end
    cmpl $32, %eax
    je .LreverseWordsword_end
    movl %eax, %edi
    call is_vowel
    addl %eax, %r14d
    incl %ecx
    jmp .LreverseWordscnt
.LreverseWordsword_end:
    cmpl %r12d, %r14d
    jne .LreverseWordsafter
    movl %r13d, %edx
    movl %ecx, %esi
    decl %esi
.LreverseWordsrev:
    cmpl %esi, %edx
    jge .LreverseWordsafter
    movslq %edx, %rdx
    movslq %esi, %rsi
    movb (%rbx,%rdx,1), %r8b
    movb (%rbx,%rsi,1), %r9b
    movb %r9b, (%rbx,%rdx,1)
    movb %r8b, (%rbx,%rsi,1)
    incl %edx
    decl %esi
    jmp .LreverseWordsrev
.LreverseWordsafter:
    cmpb $0, (%rbx,%rcx,1)
    je .LreverseWordsfin
    incl %ecx
    jmp .LreverseWordsnext_word
.LreverseWordsfin:
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

