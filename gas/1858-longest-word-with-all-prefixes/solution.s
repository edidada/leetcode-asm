# LeetCode 1858. Longest Word With All Prefixes
# char *longestWord(char **words, int wordsSize)
# 先按（长度升序，字典序升序）排序。按顺序处理每个单词：
# 长度 1 的单词一定合法；其它单词只需检查去掉最后一个字符后的前缀
# 是否是已经标记为合法的单词。排序后同长度的单词连续，二分定位前缀块。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 rax

    .text
    .globl  longestWord
    .type   longestWord, @function
longestWord:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # words
    movl    %esi, %r13d             # wordsSize

    # 插入排序：长度升序，长度相同按字典序升序
    movl    $1, %r14d
.Llw_ins_outer:
    cmpl    %r13d, %r14d
    jge     .Llw_sorted
    movq    (%r12,%r14,8), %r15     # key
    leal    -1(%r14), %ebx
.Llw_ins_inner:
    testl   %ebx, %ebx
    js      .Llw_ins_place
    movq    (%r12,%rbx,8), %rdi
    movq    %r15, %rsi
    call    .Lcmp
    testl   %eax, %eax
    jle     .Llw_ins_place
    movq    (%r12,%rbx,8), %rax
    movq    %rax, 8(%r12,%rbx,8)
    decl    %ebx
    jmp     .Llw_ins_inner
.Llw_ins_place:
    leal    1(%rbx), %eax
    movq    %r15, (%r12,%rax,8)
    incl    %r14d
    jmp     .Llw_ins_outer

.Llw_sorted:
    leaq    lw_valid(%rip), %rdi
    xorl    %eax, %eax
    movq    %r13, %rcx
    cld
    rep stosb
    movl    $0, lw_bestlen(%rip)
    movq    $0, lw_bestptr(%rip)
    leaq    lw_valid(%rip), %r8
    xorl    %r14d, %r14d
.Llw_val_loop:
    cmpl    %r13d, %r14d
    jge     .Llw_finish
    movq    (%r12,%r14,8), %r15

    xorl    %ecx, %ecx              # 当前单词长度
.Llw_vlen:
    cmpb    $0, (%r15,%rcx)
    je      .Llw_vlen_done
    incl    %ecx
    jmp     .Llw_vlen
.Llw_vlen_done:
    cmpl    $1, %ecx
    je      .Llw_single
    leal    -1(%rcx), %ebx          # 前缀长度 L

    # 二分查找长度为 L 的单词块起点
    xorl    %r9d, %r9d
    movl    %r13d, %r10d
.Llw_bs:
    cmpl    %r10d, %r9d
    jge     .Llw_bs_done
    leal    (%r9,%r10), %r11d
    shrl    $1, %r11d
    movq    (%r12,%r11,8), %rsi
    xorl    %edx, %edx
.Llw_mlen:
    cmpb    $0, (%rsi,%rdx)
    je      .Llw_mlen_done
    incl    %edx
    jmp     .Llw_mlen
.Llw_mlen_done:
    cmpl    %ebx, %edx
    jl      .Llw_bs_right
    movl    %r11d, %r10d
    jmp     .Llw_bs
.Llw_bs_right:
    leal    1(%r11), %r9d
    jmp     .Llw_bs

.Llw_bs_done:
.Llw_scan_block:
    cmpl    %r13d, %r9d
    jge     .Llw_next_word
    movq    (%r12,%r9,8), %rsi
    cmpb    $0, (%rsi,%rbx)         # 长度必须恰好为 L
    jne     .Llw_next_word
    cmpb    $0, (%r8,%r9)           # 前缀本身必须合法
    je      .Llw_blk_next
    xorl    %edx, %edx
.Llw_cmp_pref:
    cmpl    %ebx, %edx
    jge     .Llw_valid
    movb    (%rsi,%rdx), %al
    cmpb    (%r15,%rdx), %al
    jne     .Llw_blk_next
    incl    %edx
    jmp     .Llw_cmp_pref
.Llw_blk_next:
    incl    %r9d
    jmp     .Llw_scan_block

.Llw_single:
    movb    $1, (%r8,%r14)
    jmp     .Llw_update
.Llw_valid:
    movb    $1, (%r8,%r14)
.Llw_update:
    cmpl    %ecx, lw_bestlen(%rip)
    jge     .Llw_next_word
    movl    %ecx, lw_bestlen(%rip)
    movq    %r15, lw_bestptr(%rip)
.Llw_next_word:
    incl    %r14d
    jmp     .Llw_val_loop

.Llw_finish:
    leaq    lw_buffer(%rip), %rdi
    movq    lw_bestptr(%rip), %rax
    testq   %rax, %rax
    jz      .Llw_empty
    xorl    %ecx, %ecx
.Llw_copy:
    movb    (%rax,%rcx), %dl
    movb    %dl, (%rdi,%rcx)
    testb   %dl, %dl
    jz      .Llw_retbuf
    incl    %ecx
    jmp     .Llw_copy
.Llw_empty:
    movb    $0, (%rdi)
.Llw_retbuf:
    movq    %rdi, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   longestWord, .-longestWord

# 比较字符串：先比长度，再比字典序。rdi = a, rsi = b，返回 eax
.Lcmp:
    xorl    %ecx, %ecx
.Lcmp_la:
    cmpb    $0, (%rdi,%rcx)
    je      .Lcmp_la_done
    incl    %ecx
    jmp     .Lcmp_la
.Lcmp_la_done:
    xorl    %edx, %edx
.Lcmp_lb:
    cmpb    $0, (%rsi,%rdx)
    je      .Lcmp_lb_done
    incl    %edx
    jmp     .Lcmp_lb
.Lcmp_lb_done:
    cmpl    %edx, %ecx
    jl      .Lcmp_less
    jg      .Lcmp_greater
    xorl    %r8d, %r8d
.Lcmp_lex:
    cmpl    %ecx, %r8d
    jge     .Lcmp_equal
    movb    (%rdi,%r8), %al
    movb    (%rsi,%r8), %r9b
    cmpb    %r9b, %al
    jb      .Lcmp_less
    ja      .Lcmp_greater
    incl    %r8d
    jmp     .Lcmp_lex
.Lcmp_less:
    movl    $-1, %eax
    ret
.Lcmp_greater:
    movl    $1, %eax
    ret
.Lcmp_equal:
    xorl    %eax, %eax
    ret

    .bss
lw_valid:
    .zero   1000
lw_buffer:
    .zero   64
    .align  4
lw_bestlen:
    .zero   4
lw_bestptr:
    .zero   8

    .section .note.GNU-stack,"",@progbits