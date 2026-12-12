# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1388. Pizza With 3n Slices
    # int maxSizeSlices(int* slices, int slicesSize)
    #
    # 环形数组中取 len/3 个互不相邻的元素：分别「去掉最后一个」和「去掉第一个」做两趟
    # 线性 DP，取较大值。
    .bss
    .balign 16
tb88:
    .zero 90000 * 4
    .text
    # int f88(int* arr, int len, int picks)  —— 线性不相邻取 picks 个的最大和
f88:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d  # len
    movl %edx, %r14d  # picks
    leaq tb88(%rip), %r15
    movl %r14d, %eax
    incl %eax
    movl %eax, st88(%rip)
    leaq tb88(%rip), %rdi
    movl $90000, %ecx
    movl $-1000000000, %eax
    rep stosl
    movl $0, (%r15)
    movl st88(%rip), %eax
    movl %eax, %ecx
    movl $0, (%r15,%rcx,4)  # dp[1][0]
    cmpl $1, %r14d
    jl .Lf88i2
    leal 1(%rax), %ecx
    movl (%r12), %edx
    movl %edx, (%r15,%rcx,4)  # dp[1][1]
.Lf88i2:
    movl $2, %ebx
.Lf88row:
    cmpl %r13d, %ebx
    jg .Lf88done
    movl %ebx, %eax
    decl %eax
    imull st88(%rip), %eax
    movl %eax, %r8d
    movl %ebx, %eax
    subl $2, %eax
    imull st88(%rip), %eax
    movl %eax, %r9d
    movl %ebx, %eax
    imull st88(%rip), %eax
    movl %eax, %r10d
    movslq %ebx, %rax
    movl -4(%r12,%rax,4), %r11d
    xorl %ecx, %ecx
.Lf88col:
    cmpl %r14d, %ecx
    jg .Lf88cold
    movl %r8d, %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    movl (%r15,%rdx,4), %eax  # dp[i-1][j]
    testl %ecx, %ecx
    jz .Lf88st
    movl %r9d, %edx
    addl %ecx, %edx
    decl %edx
    movslq %edx, %rdx
    movl (%r15,%rdx,4), %esi
    cmpl $-1000000000, %esi
    je .Lf88st
    addl %r11d, %esi
    cmpl %eax, %esi
    jle .Lf88st
    movl %esi, %eax
.Lf88st:
    movl %r10d, %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    movl %eax, (%r15,%rdx,4)
    incl %ecx
    jmp .Lf88col
.Lf88cold:
    incl %ebx
    jmp .Lf88row
.Lf88done:
    movl %r13d, %eax
    imull st88(%rip), %eax
    addl %r14d, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .globl maxSizeSlices
maxSizeSlices:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %r12d, %eax
    xorl %edx, %edx
    movl $3, %ecx
    divl %ecx
    movl %eax, %r13d  # picks
    movq %rbx, %rdi
    movl %r12d, %esi
    decl %esi
    movl %r13d, %edx
    call f88
    movl %eax, %r14d
    leaq 4(%rbx), %rdi
    movl %r12d, %esi
    decl %esi
    movl %r13d, %edx
    call f88
    cmpl %r14d, %eax
    jle .LmaxSizeSlicesr
    movl %eax, %r14d
.LmaxSizeSlicesr:
    movl %r14d, %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .bss
    .balign 16
st88:
    .zero 1 * 4
    .section .note.GNU-stack,"",@progbits

