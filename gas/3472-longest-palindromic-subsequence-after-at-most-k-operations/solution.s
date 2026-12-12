# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3472. Longest Palindromic Subsequence After at Most K Operations
    # int longestPalindromicSubsequence(char *s, int k)
    # dp[i][j][c] = longest palindromic subsequence in s[i..j] using at most c
    # changes.  Matching s[i] and s[j] costs their cyclic alphabet distance.
    #
    # System V AMD64 ABI: rdi = s, esi = k, return value eax
    .bss
    .balign 4
lp_dp:
    .zero 8100000 * 4
    .text
    .globl longestPalindromicSubsequence
longestPalindromicSubsequence:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movq %rdi, %r12  # s
    movl %esi, %r14d  # k
    xorl %r13d, %r13d
.LlongestPalindromicSubsequencestrlen:
    cmpb $0, (%r12,%r13,1)
    je .LlongestPalindromicSubsequencelen_done
    incl %r13d
    jmp .LlongestPalindromicSubsequencestrlen
.LlongestPalindromicSubsequencelen_done:
    leaq lp_dp(%rip), %r15
    movl %r14d, %ebp
    incl %ebp  # stride = k + 1
    # byte offsets
    movl %ebp, %eax
    shll $2, %eax
    movl %eax, %r9d  # stepC
    negl %r9d
    movslq %r9d, %r9  # -stepC (sign extended)
    movl %r13d, %eax
    imull %ebp, %eax
    shll $2, %eax
    movl %eax, %r8d  # stepRow
    movl %r13d, %eax
    decl %eax
    imull %ebp, %eax
    shll $2, %eax
    movl %eax, %r10d  # stepDiag
    # length 1: all budgets are 1
    xorl %ecx, %ecx  # i
.LlongestPalindromicSubsequenceinit_loop:
    cmpl %r13d, %ecx
    jge .LlongestPalindromicSubsequenceinit_done
    movl %ecx, %eax
    imull %r13d, %eax
    addl %ecx, %eax
    imull %ebp, %eax
    shlq $2, %rax
    leaq (%r15,%rax,1), %rdi
    xorl %edx, %edx
.LlongestPalindromicSubsequenceinit_c:
    cmpl %r14d, %edx
    jg .LlongestPalindromicSubsequenceinit_next
    movl $1, (%rdi,%rdx,4)
    incl %edx
    jmp .LlongestPalindromicSubsequenceinit_c
.LlongestPalindromicSubsequenceinit_next:
    incl %ecx
    jmp .LlongestPalindromicSubsequenceinit_loop
.LlongestPalindromicSubsequenceinit_done:
    movl $2, 24(%rsp)  # len
.LlongestPalindromicSubsequencelen_loop:
    movl 24(%rsp), %eax
    cmpl %r13d, %eax
    jg .LlongestPalindromicSubsequenceanswer
    movl $0, 28(%rsp)  # i
.LlongestPalindromicSubsequencei_loop:
    movl 28(%rsp), %eax
    addl 24(%rsp), %eax
    cmpl %r13d, %eax
    jg .LlongestPalindromicSubsequencenext_len
    movl 28(%rsp), %eax
    addl 24(%rsp), %eax
    decl %eax
    movl %eax, 32(%rsp)  # j
    # d = cyclic distance between s[i] and s[j]
    movl 28(%rsp), %ecx
    movslq %ecx, %rcx
    movzbl (%r12,%rcx,1), %eax
    movl 32(%rsp), %edx
    movslq %edx, %rdx
    movzbl (%r12,%rdx,1), %edx
    subl %edx, %eax
    movl %eax, %ecx
    sarl $31, %ecx
    xorl %ecx, %eax
    subl %ecx, %eax
    cmpl $13, %eax
    jle .LlongestPalindromicSubsequencedist_ok
    movl $26, %ecx
    subl %eax, %ecx
    movl %ecx, %eax
.LlongestPalindromicSubsequencedist_ok:
    movl %eax, 36(%rsp)  # d
    # base pointer for (i, j, 0)
    movl 28(%rsp), %eax
    imull %r13d, %eax
    addl 32(%rsp), %eax
    imull %ebp, %eax
    shlq $2, %rax
    leaq (%r15,%rax,1), %rbx
    xorl %r11d, %r11d  # c
.LlongestPalindromicSubsequencec_loop:
    cmpl %r14d, %r11d
    jg .LlongestPalindromicSubsequencenext_i
    leaq (%rbx,%r8,1), %rsi
    movl (%rsi,%r11,4), %eax  # dp[i+1][j][c]
    leaq (%rbx,%r9,1), %rsi
    movl (%rsi,%r11,4), %edx  # dp[i][j-1][c]
    cmpl %eax, %edx
    cmovgl %edx, %eax
    movl 36(%rsp), %ecx
    cmpl %ecx, %r11d
    jl .LlongestPalindromicSubsequencestore_cell
    xorl %edx, %edx  # diagonal contribution
    cmpl $2, 24(%rsp)
    je .LlongestPalindromicSubsequencediag_zero
    movl %r11d, %ecx
    subl 36(%rsp), %ecx
    movslq %ecx, %rcx
    leaq (%rbx,%r10,1), %rsi
    movl (%rsi,%rcx,4), %edx
.LlongestPalindromicSubsequencediag_zero:
    addl $2, %edx
    cmpl %eax, %edx
    cmovgl %edx, %eax
.LlongestPalindromicSubsequencestore_cell:
    movl %eax, (%rbx,%r11,4)
    incl %r11d
    jmp .LlongestPalindromicSubsequencec_loop
.LlongestPalindromicSubsequencenext_i:
    incl 28(%rsp)
    jmp .LlongestPalindromicSubsequencei_loop
.LlongestPalindromicSubsequencenext_len:
    incl 24(%rsp)
    jmp .LlongestPalindromicSubsequencelen_loop
.LlongestPalindromicSubsequenceanswer:
    movl %r13d, %eax
    decl %eax
    imull %ebp, %eax
    addl %r14d, %eax
    shlq $2, %rax
    movl (%r15,%rax,1), %eax
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

