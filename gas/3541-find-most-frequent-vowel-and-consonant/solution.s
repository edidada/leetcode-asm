# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3541. Find Most Frequent Vowel and Consonant
    # int maxFreqSum(char *s)
    # 统计每个字母出现次数，分别取元音和辅音的最大频率后相加。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl maxFreqSum
maxFreqSum:
    subq $104, %rsp  # int counts[26]
    movq %rdi, %r8  # s
    movq %rsp, %rdi
    xorl %eax, %eax
    movl $26, %ecx
    rep stosl
    xorl %ecx, %ecx
.LmaxFreqSumcount:
    movzbl (%r8,%rcx,1), %eax
    testb %al, %al
    jz .LmaxFreqSumtally
    subl $97, %eax
    incl (%rsp,%rax,4)
    incl %ecx
    jmp .LmaxFreqSumcount
.LmaxFreqSumtally:
    xorl %r8d, %r8d  # max vowel frequency
    xorl %r9d, %r9d  # max consonant frequency
    xorl %ecx, %ecx
.LmaxFreqSumtloop:
    cmpl $26, %ecx
    jge .LmaxFreqSumdone
    movl (%rsp,%rcx,4), %eax
    cmpl $0, %ecx  # 'a'
    je .LmaxFreqSumvowel
    cmpl $4, %ecx  # 'e'
    je .LmaxFreqSumvowel
    cmpl $8, %ecx  # 'i'
    je .LmaxFreqSumvowel
    cmpl $14, %ecx  # 'o'
    je .LmaxFreqSumvowel
    cmpl $20, %ecx  # 'u'
    je .LmaxFreqSumvowel
    cmpl %r9d, %eax
    jle .LmaxFreqSumnext
    movl %eax, %r9d
    jmp .LmaxFreqSumnext
.LmaxFreqSumvowel:
    cmpl %r8d, %eax
    jle .LmaxFreqSumnext
    movl %eax, %r8d
.LmaxFreqSumnext:
    incl %ecx
    jmp .LmaxFreqSumtloop
.LmaxFreqSumdone:
    movl %r8d, %eax
    addl %r9d, %eax
    addq $104, %rsp
    ret
    .section .note.GNU-stack,"",@progbits

