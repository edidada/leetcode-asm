# LeetCode 819. Most Common Word
# char *mostCommonWord(char *paragraph, char **banned, int bannedSize)
# 把段落的单词统一转成小写（过滤标点）收集成词表，再统计非禁用词的出现次数，取次数最多者。
#
# System V AMD64 ABI: rdi = paragraph, rsi = banned, edx = bannedSize, 返回值 rax

    .text
    .globl  mostCommonWord
    .type   mostCommonWord, @function
mostCommonWord:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # paragraph
    movq    %rsi, %r13              # banned
    movl    %edx, %r14d             # bannedSize
    leaq    mc_ptrs(%rip), %r15
    leaq    mc_pool(%rip), %rbx
    xorl    %r11d, %r11d            # 词数

.Lmcw_parse:
    movzbl  (%r12), %eax
    testl   %eax, %eax
    jz      .Lmcw_parseend
    # 是否为字母
    cmpl    $97, %eax               # 'a'
    jb      .Lmcw_maybeupper
    cmpl    $122, %eax              # 'z'
    jbe     .Lmcw_wordstart
    jmp     .Lmcw_skipchar
.Lmcw_maybeupper:
    cmpl    $65, %eax               # 'A'
    jb      .Lmcw_skipchar
    cmpl    $90, %eax               # 'Z'
    ja      .Lmcw_skipchar
.Lmcw_wordstart:
    movq    %rbx, %r8               # 本词在池中的起点
    movq    %rbx, %r9               # 写入位置
.Lmcw_copyword:
    movzbl  (%r12), %eax
    testl   %eax, %eax
    jz      .Lmcw_wordend
    cmpl    $97, %eax               # 'a'
    jb      .Lmcw_cupper
    cmpl    $122, %eax              # 'z'
    jbe     .Lmcw_cstore
    jmp     .Lmcw_wordend
.Lmcw_cupper:
    cmpl    $65, %eax               # 'A'
    jb      .Lmcw_wordend
    cmpl    $90, %eax               # 'Z'
    ja      .Lmcw_wordend
    addl    $32, %eax               # 转小写
.Lmcw_cstore:
    movb    %al, (%r9)
    incq    %r9
    incq    %r12
    jmp     .Lmcw_copyword
.Lmcw_wordend:
    movb    $0, (%r9)
    leaq    1(%r9), %rax
    movq    %rax, %rbx
    movslq  %r11d, %rax
    movq    %r8, (%r15,%rax,8)
    incl    %r11d
    jmp     .Lmcw_parse
.Lmcw_skipchar:
    incq    %r12
    jmp     .Lmcw_parse
.Lmcw_parseend:
    # 统计
    xorl    %ebp, %ebp              # i
    xorl    %r10d, %r10d            # 最优出现次数
    xorq    %r9, %r9                # 最优词指针
.Lmcw_outer:
    cmpl    %r11d, %ebp
    jge     .Lmcw_done
    movslq  %ebp, %rax
    movq    (%r15,%rax,8), %rsi     # 候选词
    # 是否被禁用
    xorl    %ecx, %ecx
.Lmcw_banloop:
    cmpl    %r14d, %ecx
    jge     .Lmcw_notbanned
    movslq  %ecx, %rax
    movq    (%r13,%rax,8), %rdi
    pushq   %rsi
    call    .Lmcw_zstrcmp
    popq    %rsi
    testl   %eax, %eax
    jnz     .Lmcw_nextword
    incl    %ecx
    jmp     .Lmcw_banloop
.Lmcw_notbanned:
    # 统计出现次数
    xorl    %r8d, %r8d              # 次数
    xorl    %ecx, %ecx
.Lmcw_cnt:
    cmpl    %r11d, %ecx
    jge     .Lmcw_cntdone
    movslq  %ecx, %rax
    movq    (%r15,%rax,8), %rdi
    pushq   %rsi
    call    .Lmcw_zstrcmp
    popq    %rsi
    testl   %eax, %eax
    jz      .Lmcw_cntnext
    incl    %r8d
.Lmcw_cntnext:
    incl    %ecx
    jmp     .Lmcw_cnt
.Lmcw_cntdone:
    cmpl    %r10d, %r8d
    jle     .Lmcw_nextword
    movl    %r8d, %r10d
    movq    %rsi, %r9
.Lmcw_nextword:
    incl    %ebp
    jmp     .Lmcw_outer
.Lmcw_done:
    movq    %r9, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   mostCommonWord, .-mostCommonWord

# zstrcmp：rsi 与 rdi 比较，相等返回 1，否则 0（只破坏 eax/edx/rsi/rdi）
.Lmcw_zstrcmp:
.Lmcw_zc:
    movzbl  (%rsi), %eax
    movzbl  (%rdi), %edx
    cmpl    %edx, %eax
    jne     .Lmcw_zno
    testl   %eax, %eax
    jz      .Lmcw_zyes
    incq    %rsi
    incq    %rdi
    jmp     .Lmcw_zc
.Lmcw_zyes:
    movl    $1, %eax
    ret
.Lmcw_zno:
    xorl    %eax, %eax
    ret

    .bss
    .align  8
mc_ptrs:
    .zero   4800
mc_n:
    .zero   4
mc_pool:
    .zero   8000

    .section .note.GNU-stack,"",@progbits
