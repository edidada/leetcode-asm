# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3545. Minimum Deletions for At Most K Distinct Characters
    # int minDeletion(char *s, int k)
    # 统计每个字母的频率，降序排序后保留出现次数最多的 k 种，删除其余字符。
    #
    # System V AMD64 ABI: rdi = s, esi = k
    .text
    .globl minDeletion
minDeletion:
    subq $104, %rsp  # int counts[26]
    movq %rdi, %r8  # s
    movq %rsp, %rdi
    xorl %eax, %eax
    movl $26, %ecx
    rep stosl
    xorl %ecx, %ecx
.LminDeletioncount:
    movzbl (%r8,%rcx,1), %eax
    testb %al, %al
    jz .LminDeletionsort
    subl $97, %eax
    incl (%rsp,%rax,4)
    incl %ecx
    jmp .LminDeletioncount
.LminDeletionsort:
    xorl %ecx, %ecx  # i = 0
.LminDeletionouter:
    cmpl $25, %ecx
    jge .LminDeletionsum
    movl %ecx, %edx  # index of maximum
    leal 1(%rcx), %r9d  # j = i + 1
.LminDeletioninner:
    cmpl $26, %r9d
    jge .LminDeletionswap
    movl (%rsp,%r9,4), %eax
    cmpl (%rsp,%rdx,4), %eax
    jle .LminDeletioninner_next
    movl %r9d, %edx
.LminDeletioninner_next:
    incl %r9d
    jmp .LminDeletioninner
.LminDeletionswap:
    cmpl %ecx, %edx
    je .LminDeletionouter_next
    movl (%rsp,%rcx,4), %eax
    movl (%rsp,%rdx,4), %r10d
    movl %r10d, (%rsp,%rcx,4)
    movl %eax, (%rsp,%rdx,4)
.LminDeletionouter_next:
    incl %ecx
    jmp .LminDeletionouter
.LminDeletionsum:
    movl %esi, %ecx  # keep the k most frequent letters
    xorl %eax, %eax
.LminDeletionsum_loop:
    cmpl $26, %ecx
    jge .LminDeletiondone
    addl (%rsp,%rcx,4), %eax
    incl %ecx
    jmp .LminDeletionsum_loop
.LminDeletiondone:
    addq $104, %rsp
    ret
    .section .note.GNU-stack,"",@progbits

