# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3404. Count Special Subsequences
    # long long numberOfSubsequences(int* nums, int numsSize)
    #
    .bss
    .balign 4
rc4:
    .zero 1002001 * 4
    .text
    .globl numberOfSubsequences
numberOfSubsequences:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movq %rdi, %r12
    movl %esi, %r13d
    leaq rc4(%rip), %rbx
    movq %rbx, %rdi
    movl $1002001, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %r14d, %r14d
    xorl %r15d, %r15d
.LnumberOfSubsequencesrl:
    cmpl %r13d, %r15d
    jge .LnumberOfSubsequencesrd
    leal -2(%r15d), %eax
    testl %eax, %eax
    js .LnumberOfSubsequencesins
    movl %eax, 8(%rsp)
    xorl %ecx, %ecx
.LnumberOfSubsequencespl:
    movl 8(%rsp), %eax
    decl %eax
    cmpl %eax, %ecx
    jge .LnumberOfSubsequencespld
    movl %ecx, 16(%rsp)
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edi
    movslq 8(%rsp), %rax
    movl (%r12,%rax,4), %esi
    call key_of
    cdqe 
    incl (%rbx,%rax,4)
    movl 16(%rsp), %ecx
    incl %ecx
    jmp .LnumberOfSubsequencespl
.LnumberOfSubsequencespld:
.LnumberOfSubsequencesins:
    leal 2(%r15d), %eax
    movl %eax, 24(%rsp)
.LnumberOfSubsequencessl:
    movl 24(%rsp), %eax
    cmpl %r13d, %eax
    jge .LnumberOfSubsequencessld
    movslq %eax, %rax
    movl (%r12,%rax,4), %edi
    movslq %r15d, %rax
    movl (%r12,%rax,4), %esi
    call key_of
    cdqe 
    movslq (%rbx,%rax,4), %rax
    addq %rax, %r14
    incl 24(%rsp)
    jmp .LnumberOfSubsequencessl
.LnumberOfSubsequencessld:
    incl %r15d
    jmp .LnumberOfSubsequencesrl
.LnumberOfSubsequencesrd:
    movq %r14, %rax
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---- 内部：约分后的比值键 (a/g)*1001 + (b/g)，edi = a，esi = b ----
key_of:
    movl %edi, %r8d
    movl %esi, %r9d
    movl %edi, %eax
    movl %esi, %ecx
.Lkey_ofkg:
    testl %ecx, %ecx
    jz .Lkey_ofkgd
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .Lkey_ofkg
.Lkey_ofkgd:
    movl %eax, %r10d
    movl %r8d, %eax
    xorl %edx, %edx
    divl %r10d
    imull $1001, %eax
    movl %eax, %r11d
    movl %r9d, %eax
    xorl %edx, %edx
    divl %r10d
    addl %r11d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

