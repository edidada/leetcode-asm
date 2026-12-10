# LeetCode 290. Word Pattern
# bool wordPattern(char *pattern, char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = pattern, rsi = s, 返回值 al
# pattern 字符与单词槽位双向绑定：同一字符必须对应同一单词，同一单词也不能对应两个字符

    .text
    .globl  wordPattern
    .type   wordPattern, @function
wordPattern:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # pattern
    movq    %rsi, %r12              # s
    leaq    wp_pat_slot(%rip), %rdi
    xorl    %eax, %eax
    movl    $64, %ecx
    rep stosq                       # 清空字符 -> 槽位表
    leaq    wp_pat_slot(%rip), %r9
    leaq    wp_sl_ptr(%rip), %r10
    leaq    wp_sl_len(%rip), %r11
    leaq    wp_sl_char(%rip), %rdi
    xorl    %r13d, %r13d            # 已分配槽位数
    xorl    %ebp, %ebp              # pattern 下标
.Lwp_pat_loop:
    movb    (%rbx,%rbp), %al
    testb   %al, %al
    jz      .Lwp_pat_end
.Lwp_pat_skip:
    movb    (%r12), %dl
    cmpb    $32, %dl                # ' '
    jne     .Lwp_word_start
    incq    %r12
    jmp     .Lwp_pat_skip
.Lwp_word_start:
    testb   %dl, %dl
    jz      .Lwp_bad                # 单词数少于 pattern 长度
    movq    %r12, %r15              # 单词起点
    xorl    %r14d, %r14d            # 单词长度
.Lwp_word_scan:
    movb    (%r12), %dl
    testb   %dl, %dl
    jz      .Lwp_word_end
    cmpb    $32, %dl
    je      .Lwp_word_end
    incq    %r12
    incl    %r14d
    jmp     .Lwp_word_scan
.Lwp_word_end:
    movzbl  %al, %esi               # pattern 字符
    movl    (%r9,%rsi,4), %ecx
    testl   %ecx, %ecx
    jz      .Lwp_new_word
    decl    %ecx                    # 槽位号
    cmpl    %r14d, (%r11,%rcx,4)
    jne     .Lwp_bad                # 同一字符对应了不同长度的单词
    movq    (%r10,%rcx,8), %rdx
    xorl    %r8d, %r8d
.Lwp_word_cmp:
    cmpl    %r14d, %r8d
    jge     .Lwp_advance
    movb    (%rdx,%r8), %al
    cmpb    (%r15,%r8), %al
    jne     .Lwp_bad
    incl    %r8d
    jmp     .Lwp_word_cmp
.Lwp_new_word:
    xorl    %r8d, %r8d
.Lwp_search:
    cmpl    %r13d, %r8d
    jge     .Lwp_create
    cmpl    %r14d, (%r11,%r8,4)
    jne     .Lwp_search_next
    movq    (%r10,%r8,8), %rdx
    xorl    %ecx, %ecx
.Lwp_slot_cmp:
    cmpl    %r14d, %ecx
    jge     .Lwp_reuse
    movb    (%rdx,%rcx), %al
    cmpb    (%r15,%rcx), %al
    jne     .Lwp_search_next
    incl    %ecx
    jmp     .Lwp_slot_cmp
.Lwp_reuse:
    movzbl  (%rdi,%r8), %eax        # 该槽位已属于别的字符
    cmpl    %esi, %eax
    jne     .Lwp_bad
    movl    %r8d, %eax
    incl    %eax
    movl    %eax, (%r9,%rsi,4)
    jmp     .Lwp_advance
.Lwp_search_next:
    incl    %r8d
    jmp     .Lwp_search
.Lwp_create:
    movq    %r15, (%r10,%r13,8)
    movl    %r14d, (%r11,%r13,4)
    movb    %sil, (%rdi,%r13)
    movl    %r13d, %eax
    incl    %eax
    movl    %eax, (%r9,%rsi,4)
    incl    %r13d
.Lwp_advance:
    incl    %ebp
    jmp     .Lwp_pat_loop
.Lwp_pat_end:
    movb    (%r12), %al
    cmpb    $32, %al
    jne     .Lwp_tail_check
    incq    %r12
    jmp     .Lwp_pat_end
.Lwp_tail_check:
    testb   %al, %al
    jnz     .Lwp_bad                # 单词数多于 pattern 长度
    movl    $1, %eax
    jmp     .Lwp_out
.Lwp_bad:
    xorl    %eax, %eax
.Lwp_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   wordPattern, .-wordPattern

    .bss
    .align  8
wp_pat_slot:
    .zero   1024
wp_sl_ptr:
    .zero   512
wp_sl_len:
    .zero   256
wp_sl_char:
    .zero   64

    .section .note.GNU-stack,"",@progbits