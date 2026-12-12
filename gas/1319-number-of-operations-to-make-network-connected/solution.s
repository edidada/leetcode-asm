# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1319. Number of Operations to Make Network Connected
    # int makeConnected(int n, int** connections, int connectionsSize, int* connectionsColSize)
    #
    # 并查集统计连通分量：边数少于 n-1 时不可能连通，返回 -1；
    # 否则只需「分量数 - 1」条多余边即可把所有分量串起来。
    .bss
    .balign 16
par19:
    .zero 100000 * 4
    .text
    .globl makeConnected
makeConnected:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d
    movq %rsi, %rbx
    movl %edx, %r13d
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %r13d
    jl .LmakeConnectedno
    leaq par19(%rip), %r14
    xorl %ecx, %ecx
.LmakeConnectedinit:
    cmpl %r12d, %ecx
    jge .LmakeConnectedunion
    movl %ecx, (%r14,%rcx,4)
    incl %ecx
    jmp .LmakeConnectedinit
.LmakeConnectedunion:
    xorl %r15d, %r15d
.LmakeConnectedul:
    cmpl %r13d, %r15d
    jge .LmakeConnectedcount
    movq (%rbx,%r15,8), %rax
    movl (%rax), %edi
    call find19
    movl %eax, %r8d
    movq (%rbx,%r15,8), %rax
    movl 4(%rax), %edi
    call find19
    cmpl %r8d, %eax
    je .LmakeConnectedun
    movl %r8d, (%r14,%rax,4)
.LmakeConnectedun:
    incl %r15d
    jmp .LmakeConnectedul
.LmakeConnectedcount:
    xorl %r8d, %r8d
    xorl %ecx, %ecx
.LmakeConnectedcl:
    cmpl %r12d, %ecx
    jge .LmakeConnecteddone
    movl %ecx, %edi
    call find19
    cmpl %ecx, %eax
    jne .LmakeConnectedcn
    incl %r8d
.LmakeConnectedcn:
    incl %ecx
    jmp .LmakeConnectedcl
.LmakeConnecteddone:
    movl %r8d, %eax
    decl %eax
    jmp .LmakeConnectedout
.LmakeConnectedno:
    movl $-1, %eax
.LmakeConnectedout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # int find19(int x)：只使用 rax/rdx/rdi，调用者可用 r8 暂存
find19:
    leaq par19(%rip), %rdx
.Lfind19f:
    movl (%rdx,%rdi,4), %eax
    cmpl %edi, %eax
    je .Lfind19r
    movl %eax, %edi
    jmp .Lfind19f
.Lfind19r:
    movl %edi, %eax
    ret
    .section .note.GNU-stack,"",@progbits

