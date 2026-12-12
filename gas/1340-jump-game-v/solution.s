# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1340. Jump Game V
    # int maxJumps(int* arr, int arrSize, int d)
    #
    # 记忆化搜索：从 i 出发只能跳到比 arr[i] 小的格子，左右各最多 d 步。
    .bss
    .balign 16
dp40:
    .zero 1000 * 4
garr40:
    .zero 1 * 8
gn40:
    .zero 1 * 4
gd40:
    .zero 1 * 4
    .text
    # edi = i  => eax = 从 i 出发的最长跳跃数
j40:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movl %edi, %r12d
    leaq dp40(%rip), %r8
    movl (%r8,%r12,4), %eax
    testl %eax, %eax
    jnz .Lj40ret
    movq garr40(%rip), %rbx
    movl $1, %r13d  # best
    # 向左
    movl %r12d, %r14d
    decl %r14d
.Lj40lt:
    testl %r14d, %r14d
    js .Lj40lld
    movl %r12d, %eax
    subl gd40(%rip), %eax
    cmpl %eax, %r14d
    jl .Lj40lld
    movslq %r14d, %rax
    movl (%rbx,%rax,4), %eax
    cmpl (%rbx,%r12,4), %eax
    jge .Lj40lld
    movl %r14d, %edi
    call j40
    incl %eax
    cmpl %r13d, %eax
    jle .Lj40ltn
    movl %eax, %r13d
.Lj40ltn:
    decl %r14d
    jmp .Lj40lt
.Lj40lld:
    # 向右
    movl %r12d, %r14d
    incl %r14d
.Lj40rt:
    cmpl gn40(%rip), %r14d
    jge .Lj40rd
    movl %r12d, %eax
    addl gd40(%rip), %eax
    cmpl %eax, %r14d
    jg .Lj40rd
    movslq %r14d, %rax
    movl (%rbx,%rax,4), %eax
    cmpl (%rbx,%r12,4), %eax
    jge .Lj40rd
    movl %r14d, %edi
    call j40
    incl %eax
    cmpl %r13d, %eax
    jle .Lj40rtn
    movl %eax, %r13d
.Lj40rtn:
    incl %r14d
    jmp .Lj40rt
.Lj40rd:
    leaq dp40(%rip), %r8
    movl %r13d, (%r8,%r12,4)
    movl %r13d, %eax
.Lj40ret:
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .globl maxJumps
maxJumps:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, garr40(%rip)
    movl %esi, gn40(%rip)
    movl %edx, gd40(%rip)
    leaq dp40(%rip), %rdi
    movl $1000, %ecx
    xorl %eax, %eax
    rep stosl
    movl gn40(%rip), %r12d
    xorl %r13d, %r13d  # ans
    xorl %r14d, %r14d  # i
.LmaxJumpsl:
    cmpl %r12d, %r14d
    jge .LmaxJumpsd
    movl %r14d, %edi
    call j40
    cmpl %r13d, %eax
    jle .LmaxJumpsln
    movl %eax, %r13d
.LmaxJumpsln:
    incl %r14d
    jmp .LmaxJumpsl
.LmaxJumpsd:
    movl %r13d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

