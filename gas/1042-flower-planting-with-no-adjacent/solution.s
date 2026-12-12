# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1042. Flower Planting With No Adjacent
    # int* gardenNoAdj(int n, int** paths, int pathsSize, int* pathsColSize, int* returnSize)
    #
    # 每个点的度数最多 3，颜色有 4 种，所以按编号顺序贪心一定可行。
    # 邻接表用「头插链表」的静态数组实现。
    .bss
    .balign 4
gp_head:
    .zero 10001 * 4
gp_nxt:
    .zero 40005 * 4
gp_to:
    .zero 40005 * 4
    .text
    .globl gardenNoAdj
gardenNoAdj:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, %r12d
    movq %rsi, %rbx
    movl %edx, %r13d
    movq %r8, (%rsp)
    leaq gp_head(%rip), %rdi
    movl $-1, %eax
    movl %r12d, %ecx
    incl %ecx
    rep stosl
    xorl %r14d, %r14d
    xorl %ecx, %ecx
.LgardenNoAdjbe:
    cmpl %r13d, %ecx
    jge .LgardenNoAdjbed
    movq (%rbx,%rcx,8), %rax
    movl (%rax), %edx
    movl 4(%rax), %r8d
    leaq gp_to(%rip), %r9
    movslq %r14d, %r10
    movl %r8d, (%r9,%r10,4)
    leaq gp_nxt(%rip), %r9
    leaq gp_head(%rip), %r11
    movslq %edx, %r15
    movl (%r11,%r15,4), %r11d
    movl %r11d, (%r9,%r10,4)
    leaq gp_head(%rip), %r9
    movl %r14d, (%r9,%r15,4)
    incl %r14d
    leaq gp_to(%rip), %r9
    movslq %r14d, %r10
    movl %edx, (%r9,%r10,4)
    leaq gp_nxt(%rip), %r9
    leaq gp_head(%rip), %r11
    movslq %r8d, %r15
    movl (%r11,%r15,4), %r11d
    movl %r11d, (%r9,%r10,4)
    leaq gp_head(%rip), %r9
    movl %r14d, (%r9,%r15,4)
    incl %r14d
    incl %ecx
    jmp .LgardenNoAdjbe
.LgardenNoAdjbed:
    movslq %r12d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, 8(%rsp)
    xorl %ecx, %ecx
    movq %rax, %rdx
.LgardenNoAdjzi:
    cmpl %r12d, %ecx
    jge .LgardenNoAdjzid
    movslq %ecx, %r8
    movl $0, (%rdx,%r8,4)
    incl %ecx
    jmp .LgardenNoAdjzi
.LgardenNoAdjzid:
    movl $1, %r8d
.LgardenNoAdjv:
    cmpl %r12d, %r8d
    jg .LgardenNoAdjvd
    movl $0, 16(%rsp)
    movl $0, 20(%rsp)
    movl $0, 24(%rsp)
    movl $0, 28(%rsp)
    movl $0, 32(%rsp)
    leaq gp_head(%rip), %r9
    movslq %r8d, %rax
    movl (%r9,%rax,4), %ecx
.LgardenNoAdjadj:
    cmpl $-1, %ecx
    je .LgardenNoAdjadjd
    leaq gp_to(%rip), %r9
    movslq %ecx, %rax
    movl (%r9,%rax,4), %edx
    movq 8(%rsp), %r10
    movslq %edx, %rax
    movl -4(%r10,%rax,4), %edx
    testl %edx, %edx
    jz .LgardenNoAdjnx
    movslq %edx, %rax
    movl $1, 16(%rsp,%rax,4)
.LgardenNoAdjnx:
    leaq gp_nxt(%rip), %r9
    movslq %ecx, %rax
    movl (%r9,%rax,4), %ecx
    jmp .LgardenNoAdjadj
.LgardenNoAdjadjd:
    movl $1, %edx
.LgardenNoAdjpick:
    movslq %edx, %rax
    cmpl $0, 16(%rsp,%rax,4)
    je .LgardenNoAdjgot
    incl %edx
    jmp .LgardenNoAdjpick
.LgardenNoAdjgot:
    movq 8(%rsp), %r10
    movslq %r8d, %rax
    movl %edx, -4(%r10,%rax,4)
    incl %r8d
    jmp .LgardenNoAdjv
.LgardenNoAdjvd:
    movq (%rsp), %rax
    movl %r12d, (%rax)
    movq 8(%rsp), %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

