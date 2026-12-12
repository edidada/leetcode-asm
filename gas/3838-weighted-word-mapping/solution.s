# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3838. Weighted Word Mapping
    # char *mapWordWeights(char **words, int wordsSize, int *weights, int weightsSize)
    # 每个词的权重 = 各字母权重之和，对 26 取模后按逆序字母表映射（0 -> 'z'）。
    #
    # System V AMD64 ABI: rdi = words, esi = n, rdx = weights, ecx = weightsSize
    .section .rodata
ww_z:
    .ascii "z"
    .byte 0
    .bss
    .balign 8
ww_buf:
    .zero 10005 * 1
    .text
    .globl mapWordWeights
mapWordWeights:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # words
    movl %esi, %r13d  # n
    movq %rdx, %r14  # weights
    leaq ww_buf(%rip), %rbx
    movl $26, %ebp  # 基数
    xorl %r15d, %r15d  # 词下标
.LmapWordWeightsword:
    cmpl %r13d, %r15d
    jge .LmapWordWeightsdone
    movslq %r15d, %rax
    movq (%r12,%rax,8), %rsi  # word
    xorl %r8d, %r8d  # 权重和
    xorl %ecx, %ecx
.LmapWordWeightsletter:
    movzbl (%rsi,%rcx,1), %eax
    testl %eax, %eax
    jz .LmapWordWeightsmap
    subl $97, %eax
    movslq %eax, %rdx
    addl (%r14,%rdx,4), %r8d
    incl %ecx
    jmp .LmapWordWeightsletter
.LmapWordWeightsmap:
    movl %r8d, %eax
    xorl %edx, %edx
    divl %ebp  # edx = sum % 26
    movl $25, %eax
    subl %edx, %eax  # 逆序字母偏移
    addl $97, %eax
    movslq %r15d, %rdx
    movb %al, (%rbx,%rdx,1)
    incl %r15d
    jmp .LmapWordWeightsword
.LmapWordWeightsdone:
    movslq %r13d, %rax
    movb $0, (%rbx,%rax,1)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

