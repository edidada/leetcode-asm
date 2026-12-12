# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1144. Decrease Elements To Make Array Zigzag
    # int movesToMakeZzigzag(int* nums, int n)
    #
    # 只有两种最终形态：偶数位置为峰，或奇数位置为峰。
    # 对每种形态，把该位置的数降到"两侧邻居最小值 - 1"，代价累加，两种取小。
    .text
    .globl movesToMakeZigzag
movesToMakeZigzag:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r13d, %r13d
    xorl %r14d, %r14d
    movl $0, %ebp
.LmovesToMakeZigzagpar:
    cmpl $2, %ebp
    jge .LmovesToMakeZigzagpd
    xorl %r15d, %r15d
    movl %ebp, %ecx
    movl %r15d, %r8d
    xorl %r8d, %r8d
.LmovesToMakeZigzagi:
    cmpl %r12d, %ecx
    jge .LmovesToMakeZigzagid
    movl $2147483647, %r9d
    testl %ecx, %ecx
    jz .LmovesToMakeZigzagn1
    movl %ecx, %eax
    decl %eax
    cdqe 
    movl (%rbx,%rax,4), %eax
    cmpl %r9d, %eax
    jge .LmovesToMakeZigzagn1
    movl %eax, %r9d
.LmovesToMakeZigzagn1:
    movl %ecx, %eax
    incl %eax
    cmpl %r12d, %eax
    jge .LmovesToMakeZigzagn2
    cdqe 
    movl (%rbx,%rax,4), %eax
    cmpl %r9d, %eax
    jge .LmovesToMakeZigzagn2
    movl %eax, %r9d
.LmovesToMakeZigzagn2:
    decl %r9d
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    subl %r9d, %eax
    jle .LmovesToMakeZigzagn3
    addl %eax, %r15d
.LmovesToMakeZigzagn3:
    addl $2, %ecx
    jmp .LmovesToMakeZigzagi
.LmovesToMakeZigzagid:
    cmpl $0, %ebp
    jne .LmovesToMakeZigzagodd
    movl %r15d, %r13d
    jmp .LmovesToMakeZigzagpn
.LmovesToMakeZigzagodd:
    movl %r15d, %r14d
.LmovesToMakeZigzagpn:
    incl %ebp
    jmp .LmovesToMakeZigzagpar
.LmovesToMakeZigzagpd:
    movl %r13d, %eax
    cmpl %eax, %r14d
    jge .LmovesToMakeZigzagf
    movl %r14d, %eax
.LmovesToMakeZigzagf:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

