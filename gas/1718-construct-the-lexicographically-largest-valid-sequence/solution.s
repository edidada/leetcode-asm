# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1718. Construct the Lexicographically Largest Valid Sequence
    # int* constructDistancedSequence(int n, int* returnSize)
    #
    # 回溯：位置从左到右填，数值从 n 往下试，得到的第一组解即字典序最大。
    .bss
res18:
    .zero 64 * 4
used18:
    .zero 32 * 4
m18:
    .zero 1 * 4
len18:
    .zero 1 * 4
    .text
    .globl constructDistancedSequence
    # int bt18(int pos)
bt18:
    pushq %rbx
    pushq %r12
    movl %edi, %ebx  # pos
    movl len18(%rip), %eax
    cmpl %eax, %ebx
    jge .Lbt18ok
    leaq res18(%rip), %rcx
    movslq %ebx, %rdx
    cmpl $0, (%rcx,%rdx,4)
    jne .Lbt18nextpos
    movl m18(%rip), %r12d  # v = n
.Lbt18try:
    cmpl $1, %r12d
    jl .Lbt18fail
    leaq used18(%rip), %rcx
    movslq %r12d, %rdx
    cmpl $0, (%rcx,%rdx,4)
    jne .Lbt18nextv
    cmpl $1, %r12d
    je .Lbt18one
    # 间隔位 pos+v
    movl %ebx, %eax
    addl %r12d, %eax
    cmpl len18(%rip), %eax
    jge .Lbt18nextv
    leaq res18(%rip), %rcx
    movslq %eax, %rdx
    cmpl $0, (%rcx,%rdx,4)
    jne .Lbt18nextv
    # 放置
    movslq %ebx, %rdx
    movl %r12d, (%rcx,%rdx,4)
    movslq %eax, %rdx
    movl %r12d, (%rcx,%rdx,4)
    leaq used18(%rip), %rcx
    movslq %r12d, %rdx
    movl $1, (%rcx,%rdx,4)
    movl %ebx, %edi
    call bt18
    testl %eax, %eax
    jnz .Lbt18ok
    # 撤销
    leaq res18(%rip), %rcx
    movslq %ebx, %rdx
    movl $0, (%rcx,%rdx,4)
    movl %ebx, %eax
    addl %r12d, %eax
    movslq %eax, %rdx
    movl $0, (%rcx,%rdx,4)
    leaq used18(%rip), %rcx
    movslq %r12d, %rdx
    movl $0, (%rcx,%rdx,4)
    jmp .Lbt18nextv
.Lbt18one:
    leaq res18(%rip), %rcx
    movslq %ebx, %rdx
    movl $1, (%rcx,%rdx,4)
    leaq used18(%rip), %rcx
    movl $1, 4(%rcx)
    movl %ebx, %edi
    incl %edi
    call bt18
    testl %eax, %eax
    jnz .Lbt18ok
    leaq res18(%rip), %rcx
    movslq %ebx, %rdx
    movl $0, (%rcx,%rdx,4)
    leaq used18(%rip), %rcx
    movl $0, 4(%rcx)
.Lbt18nextv:
    decl %r12d
    jmp .Lbt18try
.Lbt18nextpos:
    movl %ebx, %edi
    incl %edi
    call bt18
    jmp .Lbt18ret
.Lbt18ok:
    movl $1, %eax
    jmp .Lbt18ret
.Lbt18fail:
    xorl %eax, %eax
.Lbt18ret:
    popq %r12
    popq %rbx
    ret
constructDistancedSequence:
    pushq %rbx
    pushq %r12
    movl %edi, %ebx  # n
    movq %rsi, %r12  # returnSize
    movl %ebx, m18(%rip)
    movl %ebx, %eax
    addl %eax, %eax
    decl %eax
    movl %eax, len18(%rip)
    movl %eax, (%r12)
    # 清空
    leaq res18(%rip), %rcx
    xorl %edx, %edx
.LconstructDistancedSequencez1:
    cmpl $64, %edx
    jge .LconstructDistancedSequencez1d
    movslq %edx, %rax
    movl $0, (%rcx,%rax,4)
    incl %edx
    jmp .LconstructDistancedSequencez1
.LconstructDistancedSequencez1d:
    leaq used18(%rip), %rcx
    xorl %edx, %edx
.LconstructDistancedSequencez2:
    cmpl $32, %edx
    jge .LconstructDistancedSequencez2d
    movslq %edx, %rax
    movl $0, (%rcx,%rax,4)
    incl %edx
    jmp .LconstructDistancedSequencez2
.LconstructDistancedSequencez2d:
    xorl %edi, %edi
    call bt18
    leaq res18(%rip), %rax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

