# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4083. Minimum Deletions to Make Array Sharp
    # int minDeletions(int *nums, int numsSize)
    # a[i] XOR a[i+1] != 0 等价于相邻元素不相等；保留"每个相等连续段各一个"即可，答案 = n - 段数。
    #
    # System V AMD64 ABI: rdi = nums, esi = n
    .text
    .globl minDeletions
minDeletions:
    testl %esi, %esi
    jz .LminDeletionszero
    movl $1, %r8d  # 段数
    movl $1, %ecx
.LminDeletionsloop:
    cmpl %esi, %ecx
    jge .LminDeletionsdone
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    decl %eax
    cdqe 
    cmpl (%rdi,%rax,4), %edx
    je .LminDeletionsnext
    incl %r8d
.LminDeletionsnext:
    incl %ecx
    jmp .LminDeletionsloop
.LminDeletionsdone:
    movl %esi, %eax
    subl %r8d, %eax
    ret
.LminDeletionszero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

