# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1170. Compare Strings by Frequency of the Smallest Character
    # int* numSmallerByFrequency(char** queries, int qn, char** words, int wn, int* returnSize)
    #
    # f(s) = s 里最小字符出现的次数。把 words 的 f 值排序后，
    # 对每个 query 二分出第一个 > f(query) 的位置，答案就是剩余个数。
    .bss
    .balign 4
csf_wf:
    .zero 2005 * 4
    .text
    # int str_freq(char* s)
str_freq:
    movzbl (%rdi), %eax
    testb %al, %al
    je .Lstr_freqzero
    movb %al, %r8b
    movq %rdi, %rsi
.Lstr_freqscan:
    movzbl (%rsi), %eax
    testb %al, %al
    je .Lstr_freqsd
    cmpb %r8b, %al
    jge .Lstr_freqsn
    movb %al, %r8b
.Lstr_freqsn:
    incq %rsi
    jmp .Lstr_freqscan
.Lstr_freqsd:
    xorl %eax, %eax
.Lstr_freqcnt:
    movzbl (%rdi), %ecx
    testb %cl, %cl
    je .Lstr_freqcd
    cmpb %r8b, %cl
    jne .Lstr_freqcn
    incl %eax
.Lstr_freqcn:
    incq %rdi
    jmp .Lstr_freqcnt
.Lstr_freqcd:
    ret
.Lstr_freqzero:
    xorl %eax, %eax
    ret
    .globl numSmallerByFrequency
numSmallerByFrequency:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    movl %ecx, %r14d
    movq %r8, (%rsp)
    leaq csf_wf(%rip), %r15
    xorl %ebp, %ebp
.LnumSmallerByFrequencywl:
    cmpl %r14d, %ebp
    jge .LnumSmallerByFrequencywd
    movslq %ebp, %rax
    movq (%r13,%rax,8), %rdi
    call str_freq
    movslq %ebp, %rdx
    movl %eax, (%r15,%rdx,4)
    incl %ebp
    jmp .LnumSmallerByFrequencywl
.LnumSmallerByFrequencywd:
    # 插入排序
    movl $1, %ecx
.LnumSmallerByFrequencysi:
    cmpl %r14d, %ecx
    jge .LnumSmallerByFrequencysd2
    movslq %ecx, %rax
    movl (%r15,%rax,4), %edx
    movl %ecx, %r8d
.LnumSmallerByFrequencysh:
    testl %r8d, %r8d
    jle .LnumSmallerByFrequencyshd
    movslq %r8d, %rax
    movl -4(%r15,%rax,4), %r9d
    cmpl %edx, %r9d
    jle .LnumSmallerByFrequencyshd
    movl %r9d, (%r15,%rax,4)
    decl %r8d
    jmp .LnumSmallerByFrequencysh
.LnumSmallerByFrequencyshd:
    movslq %r8d, %rax
    movl %edx, (%r15,%rax,4)
    incl %ecx
    jmp .LnumSmallerByFrequencysi
.LnumSmallerByFrequencysd2:
    movl %r12d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %r13
    xorl %ebp, %ebp
.LnumSmallerByFrequencyql:
    cmpl %r12d, %ebp
    jge .LnumSmallerByFrequencyqd
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rdi
    call str_freq
    # 二分：第一个 > eax 的下标
    xorl %ecx, %ecx
    movl %r14d, %edx
.LnumSmallerByFrequencybs:
    cmpl %edx, %ecx
    jge .LnumSmallerByFrequencybsd
    movl %ecx, %r8d
    addl %edx, %r8d
    shrl $1, %r8d
    movslq %r8d, %r9
    movl (%r15,%r9,4), %r9d
    cmpl %eax, %r9d
    jle .LnumSmallerByFrequencybl
    movl %r8d, %edx
    jmp .LnumSmallerByFrequencybs
.LnumSmallerByFrequencybl:
    leal 1(%r8d), %ecx
    jmp .LnumSmallerByFrequencybs
.LnumSmallerByFrequencybsd:
    movl %r14d, %r8d
    subl %ecx, %r8d
    movslq %ebp, %rax
    movl %r8d, (%r13,%rax,4)
    incl %ebp
    jmp .LnumSmallerByFrequencyql
.LnumSmallerByFrequencyqd:
    movq (%rsp), %rax
    movl %r12d, (%rax)
    movq %r13, %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

