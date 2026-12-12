# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 916. Word Subsets
    # char** wordSubsets(char** words1, int words1Size, char** words2, int words2Size, int* returnSize)
    #
    # 先把 words2 里每个字母的需求取“各单词出现的最大值”，再用这个总需求筛选 words1。
    .equ MAXW, 10000
    .bss
    .balign 4
req:
    .zero 32 * 4
cnt:
    .zero 32 * 4
outw:
    .zero 10000 * 8
    .text
    .globl wordSubsets
wordSubsets:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx  # words1
    movl %esi, %r12d  # words1Size
    movq %rdx, %r13  # words2
    movl %ecx, %r14d  # words2Size
    movq %r8, 8(%rsp)  # returnSize
    xorl %ebp, %ebp  # 命中数
    # req[] = 0
    leaq req(%rip), %rdi
    xorl %eax, %eax
    xorl %ecx, %ecx
.LwordSubsetszr:
    cmpl $26, %ecx
    jge .LwordSubsetszrd
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LwordSubsetszr
.LwordSubsetszrd:
    xorl %r15d, %r15d  # words2 下标
.LwordSubsetsw2:
    cmpl %r14d, %r15d
    jge .LwordSubsetsw2d
    leaq cnt(%rip), %rdi
    xorl %eax, %eax
    xorl %ecx, %ecx
.LwordSubsetszc:
    cmpl $26, %ecx
    jge .LwordSubsetszcd
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LwordSubsetszc
.LwordSubsetszcd:
    movslq %r15d, %rax
    movq (%r13,%rax,8), %rsi
    xorl %ecx, %ecx
.LwordSubsetscw:
    movzbl (%rsi,%rcx,1), %eax
    testl %eax, %eax
    jz .LwordSubsetscwd
    subl $97, %eax
    movslq %eax, %rax
    incl (%rdi,%rax,4)
    incl %ecx
    jmp .LwordSubsetscw
.LwordSubsetscwd:
    leaq req(%rip), %rdi
    leaq cnt(%rip), %rsi
    xorl %ecx, %ecx
.LwordSubsetsup:
    cmpl $26, %ecx
    jge .LwordSubsetsupd
    movslq %ecx, %rax
    movl (%rsi,%rax,4), %edx
    cmpl (%rdi,%rax,4), %edx
    jle .LwordSubsetsupn
    movl %edx, (%rdi,%rax,4)
.LwordSubsetsupn:
    incl %ecx
    jmp .LwordSubsetsup
.LwordSubsetsupd:
    incl %r15d
    jmp .LwordSubsetsw2
.LwordSubsetsw2d:
    xorl %r15d, %r15d  # words1 下标
.LwordSubsetsw1:
    cmpl %r12d, %r15d
    jge .LwordSubsetsw1d
    leaq cnt(%rip), %rdi
    xorl %eax, %eax
    xorl %ecx, %ecx
.LwordSubsetszc2:
    cmpl $26, %ecx
    jge .LwordSubsetszc2d
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LwordSubsetszc2
.LwordSubsetszc2d:
    movslq %r15d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %ecx, %ecx
.LwordSubsetscw2:
    movzbl (%rsi,%rcx,1), %eax
    testl %eax, %eax
    jz .LwordSubsetscw2d
    subl $97, %eax
    movslq %eax, %rax
    incl (%rdi,%rax,4)
    incl %ecx
    jmp .LwordSubsetscw2
.LwordSubsetscw2d:
    leaq req(%rip), %rsi
    xorl %ecx, %ecx
.LwordSubsetschk:
    cmpl $26, %ecx
    jge .LwordSubsetshit
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    cmpl (%rsi,%rax,4), %edx
    jl .LwordSubsetsnext1
    incl %ecx
    jmp .LwordSubsetschk
.LwordSubsetshit:
    leaq outw(%rip), %rdi
    movslq %ebp, %rax
    movslq %r15d, %rdx
    movq (%rbx,%rdx,8), %rcx
    movq %rcx, (%rdi,%rax,8)
    incl %ebp
.LwordSubsetsnext1:
    incl %r15d
    jmp .LwordSubsetsw1
.LwordSubsetsw1d:
    movq 8(%rsp), %rax
    movl %ebp, (%rax)
    leaq outw(%rip), %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

