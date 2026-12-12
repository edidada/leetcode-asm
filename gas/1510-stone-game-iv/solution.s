# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1510. Stone Game IV
    # bool winnerSquareGame(int n)
    #
    # dp[i] = 存在 j 使 j*j <= i 且 dp[i - j*j] 为必败。
    .bss
dp1510:
    .zero 100005 * 1
    .text
    .globl winnerSquareGame
winnerSquareGame:
    pushq %rbx
    pushq %r12
    leaq dp1510(%rip), %rbx
    movb $0, (%rbx)
    movl %edi, %r12d
    movl $1, %ecx
.LwinnerSquareGamei:
    cmpl %r12d, %ecx
    jg .LwinnerSquareGameid
    movl $1, %r8d  # j
.LwinnerSquareGamej:
    movl %r8d, %eax
    imull %r8d, %eax
    cmpl %ecx, %eax
    jg .LwinnerSquareGamejfail
    movl %ecx, %edx
    subl %eax, %edx
    movslq %edx, %rdx
    cmpb $0, (%rbx,%rdx,1)
    je .LwinnerSquareGamewin
    incl %r8d
    jmp .LwinnerSquareGamej
.LwinnerSquareGamewin:
    movslq %ecx, %rax
    movb $1, (%rbx,%rax,1)
    jmp .LwinnerSquareGamenx
.LwinnerSquareGamejfail:
    movslq %ecx, %rax
    movb $0, (%rbx,%rax,1)
.LwinnerSquareGamenx:
    incl %ecx
    jmp .LwinnerSquareGamei
.LwinnerSquareGameid:
    movslq %r12d, %rax
    movzbl (%rbx,%rax,1), %eax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

