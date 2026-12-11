# LeetCode 2514. Count Anagrams
# int countAnagrams(char *s)
# 每个单词的不同排列数为 len! / (c1! * c2! * ...)，其中 ci 是各字母频次。
# 所有单词的排列数相乘，对 1e9+7 取模。
# 预处理阶乘与逆阶乘（费马小定理 + 快速幂），逐词统计字母频次。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  countAnagrams
    .type   countAnagrams, @function
countAnagrams:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    movl    $1000000007, %r9d       # MOD

    # 求最长单词长度
    xorl    %r13d, %r13d
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Lca_scan:
    movzbl  (%r12,%rdx), %eax
    testb   %al, %al
    jz      .Lca_scan_end
    cmpb    $32, %al                # ' '
    je      .Lca_space
    incl    %ecx
    incl    %edx
    jmp     .Lca_scan
.Lca_space:
    cmpl    %r13d, %ecx
    jle     .Lca_space_reset
    movl    %ecx, %r13d
.Lca_space_reset:
    xorl    %ecx, %ecx
    incl    %edx
    jmp     .Lca_scan
.Lca_scan_end:
    cmpl    %r13d, %ecx
    jle     .Lca_scan_done
    movl    %ecx, %r13d
.Lca_scan_done:
    # 阶乘
    leaq    ca_fact(%rip), %rbx
    movl    $1, (%rbx)
    movl    $1, %ecx
.Lca_fact:
    cmpl    %r13d, %ecx
    jg      .Lca_fact_done
    movl    -4(%rbx,%rcx,4), %eax
    call    .Lca_mulmod
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lca_fact
.Lca_fact_done:
    # 逆阶乘
    leaq    ca_invfact(%rip), %rbp
    movl    (%rbx,%r13,4), %eax
    movl    $1000000005, %ecx
    call    .Lca_powmod
    movl    %eax, (%rbp,%r13,4)
    movl    %r13d, %ecx
.Lca_inv:
    testl   %ecx, %ecx
    jle     .Lca_inv_done
    movl    (%rbp,%rcx,4), %eax
    call    .Lca_mulmod
    movl    %eax, -4(%rbp,%rcx,4)
    decl    %ecx
    jmp     .Lca_inv
.Lca_inv_done:
    movl    $1, %r14d               # answer
    xorl    %r15d, %r15d            # index into s

.Lca_words:
    movzbl  (%r12,%r15), %eax
    testb   %al, %al
    jz      .Lca_finish
    cmpb    $32, %al
    jne     .Lca_word_start
    incl    %r15d
    jmp     .Lca_words

.Lca_word_start:
    leaq    ca_cnt(%rip), %rdi
    movl    $26, %ecx
    xorl    %eax, %eax
    cld
    rep stosl
    xorl    %r13d, %r13d            # word length
.Lca_letters:
    movzbl  (%r12,%r15), %eax
    testb   %al, %al
    jz      .Lca_word_end
    cmpb    $32, %al
    je      .Lca_word_end
    subl    $97, %eax               # 'a'
    leaq    ca_cnt(%rip), %rdi
    incl    (%rdi,%rax,4)
    incl    %r13d
    incl    %r15d
    jmp     .Lca_letters
.Lca_word_end:
    # answer *= len!
    movl    (%rbx,%r13,4), %eax
    movl    %r14d, %ecx
    call    .Lca_mulmod
    movl    %eax, %r14d
    # answer *= 1 / (c1! ... c26!)
    leaq    ca_cnt(%rip), %rdi
    xorl    %r8d, %r8d
.Lca_cnt_loop:
    cmpl    $26, %r8d
    jge     .Lca_word_done
    movl    (%rdi,%r8,4), %ecx
    testl   %ecx, %ecx
    jz      .Lca_cnt_next
    movl    (%rbp,%rcx,4), %eax
    movl    %r14d, %ecx
    call    .Lca_mulmod
    movl    %eax, %r14d
.Lca_cnt_next:
    incl    %r8d
    jmp     .Lca_cnt_loop
.Lca_word_done:
    jmp     .Lca_words

.Lca_finish:
    movl    %r14d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countAnagrams, .-countAnagrams

# eax * ecx mod MOD，结果在 eax；clobber rdx
.Lca_mulmod:
    imulq   %rcx, %rax
    xorl    %edx, %edx
    divq    %r9
    movl    %edx, %eax
    ret

# eax^ecx mod MOD，结果在 eax；clobber r10, r11, rdx
.Lca_powmod:
    movl    %eax, %r10d
    movl    $1, %r11d
.Lca_pw_loop:
    testl   %ecx, %ecx
    jz      .Lca_pw_done
    testl   $1, %ecx
    jz      .Lca_pw_sq
    movl    %r11d, %eax
    imulq   %r10, %rax
    xorl    %edx, %edx
    divq    %r9
    movl    %edx, %r11d
.Lca_pw_sq:
    movl    %r10d, %eax
    imulq   %r10, %rax
    xorl    %edx, %edx
    divq    %r9
    movl    %edx, %r10d
    shrl    $1, %ecx
    jmp     .Lca_pw_loop
.Lca_pw_done:
    movl    %r11d, %eax
    ret

    .bss
    .align  4
ca_fact:
    .zero   400020
ca_invfact:
    .zero   400020
ca_cnt:
    .zero   104

    .section .note.GNU-stack,"",@progbits