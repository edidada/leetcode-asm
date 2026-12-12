# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3409. Longest Subsequence With Decreasing Adjacent Difference
    # int longestSubsequence(int* nums, int numsSize)
    #
    .bss
    .balign 4
e_bst:
    .zero 90605 * 4
e_suf:
    .zero 90605 * 4
e_tmp:
    .zero 305 * 4
e_psm:
    .zero 305 * 4
    .text
    .globl longestSubsequence
longestSubsequence:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %r12
    movl %esi, %r13d
    leaq e_bst(%rip), %rbx
    leaq e_suf(%rip), %rbp
    movq %rbx, %rdi
    movl $90605, %ecx
    xorl %eax, %eax
    rep stosl
    movq %rbp, %rdi
    movl $90605, %ecx
    xorl %eax, %eax
    rep stosl
    leaq e_tmp(%rip), %r14
    leaq e_psm(%rip), %r15
    movl $1, %r8d
    xorl %r11d, %r11d
.LlongestSubsequencexl:
    cmpl %r13d, %r11d
    jge .LlongestSubsequencexd
    movslq %r11d, %rax
    movl (%r12,%rax,4), %r10d
    movl %r10d, %eax
    imull $301, %eax
    movl %eax, (%rsp)
    xorl %ecx, %ecx
.LlongestSubsequencecp:
    cmpl $301, %ecx
    jge .LlongestSubsequencecpd
    movslq %eax, %rdx
    addq %rcx, %rdx
    movl (%rbx,%rdx,4), %edx
    movl %edx, (%r14,%rcx,4)
    incl %ecx
    jmp .LlongestSubsequencecp
.LlongestSubsequencecpd:
    xorl %edx, %edx
    movl $300, %ecx
.LlongestSubsequencesf:
    testl %ecx, %ecx
    js .LlongestSubsequencesfd
    movl (%r14,%rcx,4), %eax
    cmpl %edx, %eax
    jle .LlongestSubsequencesfk
    movl %eax, %edx
.LlongestSubsequencesfk:
    movl %edx, (%r15,%rcx,4)
    decl %ecx
    jmp .LlongestSubsequencesf
.LlongestSubsequencesfd:
    movl $1, %r9d
    movl $1, %ecx
.LlongestSubsequencevl:
    cmpl $301, %ecx
    jge .LlongestSubsequencevd
    movl %r10d, %eax
    subl %ecx, %eax
    movl %eax, %edx
    sarl $31, %edx
    xorl %edx, %eax
    subl %edx, %eax
    movl %eax, 8(%rsp)
    cmpl %r10d, %ecx
    jne .LlongestSubsequencenv
    movslq %eax, %rdx
    movl (%r15,%rdx,4), %edx
    jmp .LlongestSubsequencegot
.LlongestSubsequencenv:
    movl %ecx, %eax
    imull $301, %eax
    addl 8(%rsp), %eax
    cdqe 
    movl (%rbp,%rax,4), %edx
.LlongestSubsequencegot:
    incl %edx
    movl (%rsp), %eax
    addl 8(%rsp), %eax
    cdqe 
    cmpl (%rbx,%rax,4), %edx
    jle .LlongestSubsequencevn
    movl %edx, (%rbx,%rax,4)
.LlongestSubsequencevn:
    cmpl %r9d, %edx
    jle .LlongestSubsequencev2
    movl %edx, %r9d
.LlongestSubsequencev2:
    incl %ecx
    jmp .LlongestSubsequencevl
.LlongestSubsequencevd:
    movl (%rsp), %eax
    addl $300, %eax
    cdqe 
    xorl %edx, %edx
    movl $300, %ecx
.LlongestSubsequencers:
    testl %ecx, %ecx
    js .LlongestSubsequencersd
    movl (%rbx,%rax,4), %esi
    cmpl %edx, %esi
    jle .LlongestSubsequencersk
    movl %esi, %edx
.LlongestSubsequencersk:
    movl %edx, (%rbp,%rax,4)
    decl %ecx
    decq %rax
    jmp .LlongestSubsequencers
.LlongestSubsequencersd:
    cmpl %r8d, %r9d
    jle .LlongestSubsequencexn
    movl %r9d, %r8d
.LlongestSubsequencexn:
    incl %r11d
    jmp .LlongestSubsequencexl
.LlongestSubsequencexd:
    movl %r8d, %eax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

