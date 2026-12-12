# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2099. Find Subsequence of Length K With the Largest Sum
    # int* maxSubsequence(int* nums, int numsSize, int k, int* returnSize)
    #
    # 取值最大的前 k 个（记住原下标），再按原顺序输出。
    .bss
val99:
    .zero 1005 * 4
idx99:
    .zero 1005 * 4
flg99:
    .zero 1005 * 1
out99:
    .zero 1005 * 4
    .text
    .globl maxSubsequence
maxSubsequence:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # nums
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    movq %rcx, %r14  # returnSize
    leaq val99(%rip), %r15
    leaq idx99(%rip), %r8
    xorl %ecx, %ecx
.LmaxSubsequencecp:
    cmpl %r12d, %ecx
    jge .LmaxSubsequencecpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl %edx, (%r15,%rax,4)
    movl %ecx, (%r8,%rax,4)
    incl %ecx
    jmp .LmaxSubsequencecp
.LmaxSubsequencecpd:
    movl $1, %ecx
.LmaxSubsequenceins:
    cmpl %r12d, %ecx
    jge .LmaxSubsequenceinsd
    movslq %ecx, %rax
    movl (%r15,%rax,4), %r9d
    movl (%r8,%rax,4), %r10d
    movl %ecx, %r11d
    decl %r11d
.LmaxSubsequencesh:
    testl %r11d, %r11d
    js .LmaxSubsequenceshd
    movslq %r11d, %rdx
    movl (%r15,%rdx,4), %eax
    cmpl %r9d, %eax
    jge .LmaxSubsequenceshd
    movl %eax, 4(%r15,%rdx,4)
    movl (%r8,%rdx,4), %eax
    movl %eax, 4(%r8,%rdx,4)
    decl %r11d
    jmp .LmaxSubsequencesh
.LmaxSubsequenceshd:
    movl %r11d, %eax
    incl %eax
    cdqe 
    movl %r9d, (%r15,%rax,4)
    movl %r10d, (%r8,%rax,4)
    incl %ecx
    jmp .LmaxSubsequenceins
.LmaxSubsequenceinsd:
    leaq flg99(%rip), %r9
    xorl %ecx, %ecx
.LmaxSubsequenceclr:
    cmpl %r12d, %ecx
    jge .LmaxSubsequenceclrd
    movslq %ecx, %rax
    movb $0, (%r9,%rax,1)
    incl %ecx
    jmp .LmaxSubsequenceclr
.LmaxSubsequenceclrd:
    xorl %ecx, %ecx
.LmaxSubsequencemark:
    cmpl %r13d, %ecx
    jge .LmaxSubsequencemarkd
    movslq %ecx, %rax
    movl (%r8,%rax,4), %eax
    cdqe 
    movb $1, (%r9,%rax,1)
    incl %ecx
    jmp .LmaxSubsequencemark
.LmaxSubsequencemarkd:
    leaq out99(%rip), %r10
    xorl %r11d, %r11d
    xorl %ecx, %ecx
.LmaxSubsequenceemit:
    cmpl %r12d, %ecx
    jge .LmaxSubsequenceemitd
    movslq %ecx, %rax
    cmpb $0, (%r9,%rax,1)
    je .LmaxSubsequenceen
    movl (%rbx,%rax,4), %edx
    movslq %r11d, %r11
    movl %edx, (%r10,%r11,4)
    incl %r11d
.LmaxSubsequenceen:
    incl %ecx
    jmp .LmaxSubsequenceemit
.LmaxSubsequenceemitd:
    movl %r11d, (%r14)
    movq %r10, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

