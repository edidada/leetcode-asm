# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1240. Tiling a Rectangle with the Fewest Squares
    # int tilingRectangle(int n, int m)
    #
    # 以「每列已填高度」为状态做 DFS：每次找到最矮的列，尝试放 1..k 的方块，
    # 记录全局最优并剪枝。
    .bss
    .balign 16
hg:
    .zero 16 * 4
best40:
    .zero 1 * 4
gn:
    .zero 1 * 4
gm:
    .zero 1 * 4
    .text
    .globl tilingRectangle
tilingRectangle:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %eax
    movl %esi, %ecx
    cmpl %ecx, %eax
    jge .LtilingRectangleset
    xchgl %ecx, %eax
.LtilingRectangleset:
    movl %eax, gn(%rip)  # 高度上限（较大的边）
    movl %ecx, gm(%rip)  # 宽度（较小的边）
    leaq hg(%rip), %rdi
    movl gm(%rip), %ecx
    xorl %eax, %eax
    rep stosl
    movl $100, best40(%rip)
    xorl %edi, %edi
    call fill
    movl best40(%rip), %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # void fill(int cur)
fill:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %edi, %r12d  # cur
    movl best40(%rip), %eax
    cmpl %eax, %r12d
    jge .Lfillr
    leaq hg(%rip), %rbx
    movl gm(%rip), %r10d
    xorl %r13d, %r13d  # i
    movl $1000, %r14d  # min height
    xorl %r15d, %r15d  # min index
    xorl %r8d, %r8d
.Lfillml:
    cmpl %r10d, %r8d
    jge .Lfillmld
    movl (%rbx,%r8,4), %eax
    cmpl %r14d, %eax
    jge .Lfillmln
    movl %eax, %r14d
    movl %r8d, %r15d
.Lfillmln:
    incl %r8d
    jmp .Lfillml
.Lfillmld:
    cmpl gn(%rip), %r14d
    jge .Lfillupd
    movl $1, (%rsp)  # s = 1
.Lfillsl:
    movl (%rsp), %eax
    leal (%r15d,%eax,1), %edx
    cmpl %r10d, %edx
    jg .Lfillsd
    movl %eax, %edx
    addl %r14d, %edx
    cmpl gn(%rip), %edx
    jg .Lfillsd
    xorl %r11d, %r11d
.Lfillck:
    movl (%rsp), %eax
    cmpl %eax, %r11d
    jge .Lfillplace
    leal (%r15d,%r11d,1), %eax
    movslq %eax, %rax
    cmpl %r14d, (%rbx,%rax,4)
    jne .Lfillsd
    incl %r11d
    jmp .Lfillck
.Lfillplace:
    xorl %r11d, %r11d
.Lfillst:
    movl (%rsp), %eax
    cmpl %eax, %r11d
    jge .Lfillrec
    leal (%r15d,%r11d,1), %eax
    movslq %eax, %rax
    movl (%rsp), %edx
    addl %r14d, %edx
    movl %edx, (%rbx,%rax,4)
    incl %r11d
    jmp .Lfillst
.Lfillrec:
    leal 1(%r12d), %edi
    call fill
    xorl %r11d, %r11d
.Lfillrs:
    movl (%rsp), %eax
    cmpl %eax, %r11d
    jge .Lfillrsd
    leal (%r15d,%r11d,1), %eax
    movslq %eax, %rax
    movl %r14d, (%rbx,%rax,4)
    incl %r11d
    jmp .Lfillrs
.Lfillrsd:
    incl (%rsp)
    jmp .Lfillsl
.Lfillsd:
    jmp .Lfillr
.Lfillupd:
    movl %r12d, %eax
    cmpl best40(%rip), %eax
    jge .Lfillr
    movl %eax, best40(%rip)
.Lfillr:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

