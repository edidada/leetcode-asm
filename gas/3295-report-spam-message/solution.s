# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3295. Report Spam Message
    # bool reportSpam(char **message, int messageSize,
    #                 char **bannedWords, int bannedWordsSize)
    # 统计 message 中出现在 bannedWords 里的单词个数（按出现次数计），
    # 达到 2 个即返回 true。
    #
    # System V AMD64 ABI: rdi = message, esi = messageSize,
    #                     rdx = bannedWords, ecx = bannedWordsSize, 返回值 eax
    .text
    .globl reportSpam
reportSpam:
    pushq %rbx
    pushq %rbp
    xorl %r8d, %r8d  # 命中次数
    xorl %r9d, %r9d  # message 下标
.LreportSpammsg_loop:
    cmpl %esi, %r9d
    jge .LreportSpamdone
    movq (%rdi,%r9,8), %r10
    xorl %r11d, %r11d
.LreportSpamban_loop:
    cmpl %ecx, %r11d
    jge .LreportSpamnext_msg
    movq (%rdx,%r11,8), %rbp
    xorl %ebx, %ebx
.LreportSpamcmp:
    movb (%r10,%rbx,1), %al
    cmpb (%rbp,%rbx,1), %al
    jne .LreportSpamdiff
    testb %al, %al
    jz .LreportSpammatch
    incl %ebx
    jmp .LreportSpamcmp
.LreportSpamdiff:
    incl %r11d
    jmp .LreportSpamban_loop
.LreportSpammatch:
    incl %r8d
    cmpl $2, %r8d
    jge .LreportSpamtrue
.LreportSpamnext_msg:
    incl %r9d
    jmp .LreportSpammsg_loop
.LreportSpamdone:
    xorl %eax, %eax
    cmpl $2, %r8d
    setge %al
    popq %rbp
    popq %rbx
    ret
.LreportSpamtrue:
    movl $1, %eax
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

