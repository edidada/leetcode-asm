# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1111. Maximum Nesting Depth of Two Valid Parentheses Strings
    # int* maxDepthAfterSplit(char* seq, int* returnSize)
    #
    # 按当前深度的奇偶分组：'(' 用分层前的深度取奇偶、')' 用分层后的深度取奇偶。
    # 这样同一组的深度都摊到 0/1 之间，最大值就是 ceil(原最大深度 / 2)。
    .bss
    .balign 4
md_out:
    .zero 10005 * 4
    .text
    .globl maxDepthAfterSplit
maxDepthAfterSplit:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movq %rsi, %r12
    xorl %ecx, %ecx
.LmaxDepthAfterSplitln:
    cmpb $0, (%rbx,%rcx,1)
    je .LmaxDepthAfterSplitlnd
    incl %ecx
    jmp .LmaxDepthAfterSplitln
.LmaxDepthAfterSplitlnd:
    movl %ecx, %r13d
    leaq md_out(%rip), %r14
    xorl %r15d, %r15d
    xorl %ecx, %ecx
.LmaxDepthAfterSplits:
    cmpl %r13d, %ecx
    jge .LmaxDepthAfterSplitsd
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %eax
    cmpb $40, %al
    jne .LmaxDepthAfterSplitclose
    movl %r15d, %eax
    andl $1, %eax
    movslq %ecx, %rdx
    movl %eax, (%r14,%rdx,4)
    incl %r15d
    jmp .LmaxDepthAfterSplitn
.LmaxDepthAfterSplitclose:
    decl %r15d
    movl %r15d, %eax
    andl $1, %eax
    movslq %ecx, %rdx
    movl %eax, (%r14,%rdx,4)
.LmaxDepthAfterSplitn:
    incl %ecx
    jmp .LmaxDepthAfterSplits
.LmaxDepthAfterSplitsd:
    movslq %r13d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, %rbx
    xorl %ecx, %ecx
.LmaxDepthAfterSplitcp:
    cmpl %r13d, %ecx
    jge .LmaxDepthAfterSplitcpd
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edx
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LmaxDepthAfterSplitcp
.LmaxDepthAfterSplitcpd:
    movl %r13d, (%r12)
    movq %rbx, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

