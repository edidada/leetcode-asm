# LeetCode 2559. Count Vowel Strings in Ranges
# int *vowelStrings(char **words, int wordsSize, int **queries,
#                   int queriesSize, int *queriesColSize, int *returnSize)
# 预处理前缀和：pref[i] 表示前 i 个单词中以元音开头且以元音结尾的个数。
# 每个查询 [l, r] 的答案即 pref[r + 1] - pref[l]。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = queries,
#                     ecx = queriesSize, r8 = queriesColSize, r9 = returnSize

    .text
    .globl  vowelStrings
    .type   vowelStrings, @function
vowelStrings:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12              # words
    movl    %esi, %r13d             # wordsSize
    movq    %rdx, %r14              # queries
    movl    %ecx, %r15d             # queriesSize
    movq    %r8, %rbx               # queriesColSize（本题不需要）
    movq    %r9, %rbp               # returnSize

    leaq    vs_pref(%rip), %r10
    movl    $0, (%r10)
    xorl    %ecx, %ecx
.Lvs_pref:
    cmpl    %r13d, %ecx
    jge     .Lvs_pref_done
    movq    (%r12,%rcx,8), %rsi
    movzbl  (%rsi), %eax            # 首字符
    movq    %rsi, %rdx
.Lvs_find_end:
    cmpb    $0, (%rdx)
    je      .Lvs_end_found
    incq    %rdx
    jmp     .Lvs_find_end
.Lvs_end_found:
    movzbl  -1(%rdx), %r8d          # 末字符
    leaq    vowel_tab(%rip), %r9
    subl    $97, %eax               # 'a'
    cmpl    $25, %eax
    ja      .Lvs_not_vowel
    cmpb    $0, (%r9,%rax)
    je      .Lvs_not_vowel
    subl    $97, %r8d
    cmpl    $25, %r8d
    ja      .Lvs_not_vowel
    cmpb    $0, (%r9,%r8)
    je      .Lvs_not_vowel
    movl    (%r10,%rcx,4), %eax
    incl    %eax
    movl    %eax, 4(%r10,%rcx,4)
    jmp     .Lvs_pref_next
.Lvs_not_vowel:
    movl    (%r10,%rcx,4), %eax
    movl    %eax, 4(%r10,%rcx,4)
.Lvs_pref_next:
    incl    %ecx
    jmp     .Lvs_pref
.Lvs_pref_done:
    leaq    vs_res(%rip), %r11
    xorl    %ecx, %ecx
.Lvs_qloop:
    cmpl    %r15d, %ecx
    jge     .Lvs_qdone
    movq    (%r14,%rcx,8), %rdx
    movl    (%rdx), %eax            # l
    movl    4(%rdx), %r8d           # r
    movl    4(%r10,%r8,4), %r9d
    subl    (%r10,%rax,4), %r9d
    movl    %r9d, (%r11,%rcx,4)
    incl    %ecx
    jmp     .Lvs_qloop
.Lvs_qdone:
    movl    %r15d, (%rbp)
    movq    %r11, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   vowelStrings, .-vowelStrings

    .bss
    .align  4
vs_pref:
    .zero   400020
vs_res:
    .zero   400020

    .section .rodata
# 下标为 字母 - 'a'，元音 a/e/i/o/u 处为 1
vowel_tab:
    .byte   1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0
    .byte   0, 0, 0, 0, 1, 0, 0, 0, 0, 0

    .section .note.GNU-stack,"",@progbits