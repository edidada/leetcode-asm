# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1255. Maximum Score Words Formed by Letters
    # int maxScoreWords(char** words, int wordsSize, char* letters, int lettersSize,
    #                   int* score, int scoreSize)
    #
    # wordsSize <= 14，直接枚举全部子集：对每个子集现场统计字母用量与得分，
    # 与 letters 的字母表比较，取可行子集的最大得分。
    .text
    .globl maxScoreWords
maxScoreWords:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $256, %rsp
    movq %rdi, %rbx  # words
    movl %esi, %r12d  # wordsSize
    movq %rdx, %r14  # letters
    movl %ecx, %r15d  # lettersSize
    movq %r8, %r13  # score
    leaq (%rsp), %rdi  # avail[26]
    movl $26, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %ecx, %ecx
.LmaxScoreWordscnt:
    cmpl %r15d, %ecx
    jge .LmaxScoreWordsgo
    movzbl (%r14,%rcx,1), %eax
    subl $97, %eax
    incl (%rsp,%rax,4)
    incl %ecx
    jmp .LmaxScoreWordscnt
.LmaxScoreWordsgo:
    movl $1, %eax
    movl %r12d, %ecx
    shll %cl, %eax
    movl %eax, 224(%rsp)  # 子集上限
    xorl %r8d, %r8d  # best
    xorl %r9d, %r9d  # mask
.LmaxScoreWordsml:
    cmpl 224(%rsp), %r9d
    jge .LmaxScoreWordsfin
    leaq 112(%rsp), %rdi  # tmp[26]
    movl $26, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %r10d, %r10d  # 子集得分
    xorl %r11d, %r11d  # i
.LmaxScoreWordswl:
    cmpl %r12d, %r11d
    jge .LmaxScoreWordschk
    btl %r11d, %r9d
    jnc .LmaxScoreWordswn
    movq (%rbx,%r11,8), %rsi
    xorl %ecx, %ecx
.LmaxScoreWordsch:
    movzbl (%rsi,%rcx,1), %eax
    testl %eax, %eax
    jz .LmaxScoreWordswn
    subl $97, %eax
    incl 112(%rsp,%rax,4)
    addl (%r13,%rax,4), %r10d
    incl %ecx
    jmp .LmaxScoreWordsch
.LmaxScoreWordswn:
    incl %r11d
    jmp .LmaxScoreWordswl
.LmaxScoreWordschk:
    xorl %ecx, %ecx
.LmaxScoreWordscm:
    cmpl $26, %ecx
    jge .LmaxScoreWordsok
    movl 112(%rsp,%rcx,4), %eax
    cmpl (%rsp,%rcx,4), %eax
    jg .LmaxScoreWordsnext
    incl %ecx
    jmp .LmaxScoreWordscm
.LmaxScoreWordsok:
    cmpl %r8d, %r10d
    jle .LmaxScoreWordsnext
    movl %r10d, %r8d
.LmaxScoreWordsnext:
    incl %r9d
    jmp .LmaxScoreWordsml
.LmaxScoreWordsfin:
    movl %r8d, %eax
    addq $256, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

