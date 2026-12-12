# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1915. Number of Wonderful Substrings
    # long long wonderfulSubstrings(char* word)
    #
    # 前缀奇偶掩码 + 计数：统计与当前掩码相同、以及只差一位的前缀。
    .bss
cnt15:
    .zero 1024 * 8
    .text
    .globl wonderfulSubstrings
wonderfulSubstrings:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    leaq cnt15(%rip), %rbx
    xorl %ecx, %ecx
.LwonderfulSubstringsclr:
    cmpl $1024, %ecx
    jge .LwonderfulSubstringsclrd
    movslq %ecx, %rax
    movq $0, (%rbx,%rax,8)
    incl %ecx
    jmp .LwonderfulSubstringsclr
.LwonderfulSubstringsclrd:
    movq $1, (%rbx)  # 空前缀掩码 0
    xorl %r12d, %r12d  # 当前掩码
    xorq %r13, %r13  # 答案
    movq %rdi, %r14  # 字符串游标
.LwonderfulSubstringsloop:
    movzbl (%r14), %edx
    testl %edx, %edx
    jz .LwonderfulSubstringsdone
    incq %r14
    subl $97, %edx
    movl $1, %eax
    movl %edx, %ecx
    shll %cl, %eax
    xorl %eax, %r12d  # 更新掩码
    # 同掩码
    movslq %r12d, %rax
    addq (%rbx,%rax,8), %r13
    # 只差一位
    xorl %r15d, %r15d
.LwonderfulSubstringsb:
    cmpl $10, %r15d
    jge .LwonderfulSubstringsbd
    movl $1, %eax
    movl %r15d, %ecx
    shll %cl, %eax
    xorl %r12d, %eax
    cdqe 
    addq (%rbx,%rax,8), %r13
    incl %r15d
    jmp .LwonderfulSubstringsb
.LwonderfulSubstringsbd:
    movslq %r12d, %rax
    incq (%rbx,%rax,8)
    jmp .LwonderfulSubstringsloop
.LwonderfulSubstringsdone:
    movq %r13, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

