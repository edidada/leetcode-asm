# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2140. Solving Questions With Brainpower
    # long long mostPoints(int** questions, int questionsSize, int* questionsColSize)
    #
    # 倒序 DP：dp[i] = max(dp[i+1], points[i] + dp[i + brain[i] + 1])
    .bss
dp40:
    .zero 100005 * 8
    .text
    .globl mostPoints
mostPoints:
    pushq %rbx
    movq %rdi, %rbx
    movslq %esi, %r8  # n
    leaq dp40(%rip), %r9
    movq $0, (%r9,%r8,8)
    movq %r8, %rcx
    decq %rcx
.LmostPointsloop:
    cmpq $0, %rcx
    jl .LmostPointsdone
    movq (%rbx,%rcx,8), %rax  # questions[i]
    movslq (%rax), %r10  # points
    movslq 4(%rax), %r11  # brainpower
    leaq (%rcx,%r11,1), %rdx
    incq %rdx
    xorl %eax, %eax
    cmpq %r8, %rdx
    jge .LmostPointsnofar
    movq (%r9,%rdx,8), %rax
.LmostPointsnofar:
    addq %rax, %r10
    movq 8(%r9,%rcx,8), %rax  # dp[i+1]
    cmpq %r10, %rax
    jge .LmostPointsset
    movq %r10, %rax
.LmostPointsset:
    movq %rax, (%r9,%rcx,8)
    decq %rcx
    jmp .LmostPointsloop
.LmostPointsdone:
    movq (%r9), %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

