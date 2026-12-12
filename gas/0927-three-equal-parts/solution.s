# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 927. Three Equal Parts
    # int* threeEqualParts(int* arr, int arrSize, int* returnSize)
    #
    # 1 的总数必须是 3 的倍数；把 1 分成三份，每份从自己的第一个 1 开始逐位比对，
    # 结尾的 0 属于最后一段。
    .bss
    .balign 4
res:
    .zero 2 * 4
    .text
    .globl threeEqualParts
threeEqualParts:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13  # returnSize
    xorl %r14d, %r14d  # 1 的总数
    xorl %ecx, %ecx
.LthreeEqualPartscnt:
    cmpl %r12d, %ecx
    jge .LthreeEqualPartscntd
    movslq %ecx, %rax
    cmpl $1, (%rbx,%rax,4)
    jne .LthreeEqualPartsn
    incl %r14d
.LthreeEqualPartsn:
    incl %ecx
    jmp .LthreeEqualPartscnt
.LthreeEqualPartscntd:
    leaq res(%rip), %rdi
    testl %r14d, %r14d
    jnz .LthreeEqualPartsnonzero
    movl $0, (%rdi)
    movl %r12d, %eax
    decl %eax
    movl %eax, 4(%rdi)
    movl $2, (%r13)
    movq %rdi, %rax
    jmp .LthreeEqualPartsret
.LthreeEqualPartsnonzero:
    movl %r14d, %eax
    movl $3, %ecx
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jnz .LthreeEqualPartsbad
    movl %eax, %ebp  # 每份 1 的个数
    # 找三个起点
    xorl %ecx, %ecx  # 已见 1 数
    movl $-1, %r8d  # p0
    movl $-1, %r9d  # p1
    movl $-1, %r10d  # p2
    xorl %edx, %edx  # 下标
.LthreeEqualPartsfind:
    cmpl %r12d, %edx
    jge .LthreeEqualPartsfindd
    movslq %edx, %rax
    cmpl $1, (%rbx,%rax,4)
    jne .LthreeEqualPartsfnext
    testl %r8d, %r8d
    jns .LthreeEqualPartsp1
    movl %edx, %r8d
    jmp .LthreeEqualPartsfnext
.LthreeEqualPartsp1:
    cmpl %ebp, %ecx
    jne .LthreeEqualPartsp2
    testl %r9d, %r9d
    jns .LthreeEqualPartsp2
    movl %edx, %r9d
    jmp .LthreeEqualPartsfnext
.LthreeEqualPartsp2:
    movl %ebp, %eax
    addl %ebp, %eax
    cmpl %eax, %ecx
    jne .LthreeEqualPartsfnext
    testl %r10d, %r10d
    jns .LthreeEqualPartsfnext
    movl %edx, %r10d
.LthreeEqualPartsfnext:
    movslq %edx, %rax
    cmpl $1, (%rbx,%rax,4)
    jne .LthreeEqualPartsfinc
    incl %ecx
.LthreeEqualPartsfinc:
    incl %edx
    jmp .LthreeEqualPartsfind
.LthreeEqualPartsfindd:
    # 段长 = n - p2
    movl %r12d, %r14d
    subl %r10d, %r14d
    # p1 + len <= p2 必须成立
    movl %r9d, %eax
    addl %r14d, %eax
    cmpl %r10d, %eax
    jg .LthreeEqualPartsbad
    # 逐位比较
    xorl %ecx, %ecx
.LthreeEqualPartsv1:
    cmpl %r14d, %ecx
    jge .LthreeEqualPartsv2start
    movslq %ecx, %rax
    movl %r8d, %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    movl (%rbx,%rdx,4), %r11d
    movl %r9d, %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    cmpl (%rbx,%rdx,4), %r11d
    jne .LthreeEqualPartsbad
    incl %ecx
    jmp .LthreeEqualPartsv1
.LthreeEqualPartsv2start:
    xorl %ecx, %ecx
.LthreeEqualPartsv2:
    cmpl %r14d, %ecx
    jge .LthreeEqualPartsok
    movslq %ecx, %rax
    movl %r9d, %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    movl (%rbx,%rdx,4), %r11d
    movl %r10d, %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    cmpl (%rbx,%rdx,4), %r11d
    jne .LthreeEqualPartsbad
    incl %ecx
    jmp .LthreeEqualPartsv2
.LthreeEqualPartsok:
    leaq res(%rip), %rdi
    movl %r8d, %eax
    addl %r14d, %eax
    decl %eax
    movl %eax, (%rdi)
    movl %r9d, %eax
    addl %r14d, %eax
    movl %eax, 4(%rdi)
    movl $2, (%r13)
    movq %rdi, %rax
    jmp .LthreeEqualPartsret
.LthreeEqualPartsbad:
    leaq res(%rip), %rdi
    movl $-1, (%rdi)
    movl $-1, 4(%rdi)
    movl $2, (%r13)
    movq %rdi, %rax
.LthreeEqualPartsret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

