# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1312. Minimum Insertion Steps to Make a String Palindrome
    # int minInsertions(char* s)
    #
    # 最少插入次数 = n - 最长回文子序列长度。区间 DP，按长度递增填表。
    .bss
    .balign 16
dp12:
    .zero 250000 * 4
    .text
    .globl minInsertions
minInsertions:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    xorl %r12d, %r12d
.LminInsertionscnt:
    cmpb $0, (%rbx,%r12,1)
    je .LminInsertionsgo
    incl %r12d
    jmp .LminInsertionscnt
.LminInsertionsgo:
    cmpl $1, %r12d
    jle .LminInsertionstriv
    leaq dp12(%rip), %r13
    xorl %ecx, %ecx
.LminInsertionsbase:
    cmpl %r12d, %ecx
    jge .LminInsertionslen2
    movl %ecx, %eax
    imull %r12d, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl $1, (%r13,%rax,4)
    incl %ecx
    jmp .LminInsertionsbase
.LminInsertionslen2:
    movl $2, %r14d  # 长度
.LminInsertionslp:
    cmpl %r12d, %r14d
    jg .LminInsertionsfin
    xorl %r15d, %r15d  # i
.LminInsertionsil:
    movl %r15d, %eax
    addl %r14d, %eax
    decl %eax
    cmpl %r12d, %eax
    jge .LminInsertionslenx
    movl %eax, %r8d  # j
    movzbl (%rbx,%r15,1), %r9d
    movzbl (%rbx,%r8,1), %r10d
    cmpl %r10d, %r9d
    jne .LminInsertionsdiff
    # dp[i][j] = dp[i+1][j-1] + 2
    movl %r15d, %eax
    incl %eax
    imull %r12d, %eax
    addl %r8d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %r11d
    addl $2, %r11d
    jmp .LminInsertionsst
.LminInsertionsdiff:
    movl %r15d, %eax
    incl %eax
    imull %r12d, %eax
    addl %r8d, %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %r11d  # dp[i+1][j]
    movl %r15d, %eax
    imull %r12d, %eax
    addl %r8d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %r9d  # dp[i][j-1]
    cmpl %r11d, %r9d
    jle .LminInsertionsst
    movl %r9d, %r11d
.LminInsertionsst:
    movl %r15d, %eax
    imull %r12d, %eax
    addl %r8d, %eax
    movslq %eax, %rax
    movl %r11d, (%r13,%rax,4)
    incl %r15d
    jmp .LminInsertionsil
.LminInsertionslenx:
    incl %r14d
    jmp .LminInsertionslp
.LminInsertionsfin:
    movl %r12d, %eax
    decl %eax
    movl %eax, %r8d
    xorl %eax, %eax
    imull %r12d, %eax
    addl %r8d, %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %eax
    movl %r12d, %r8d
    subl %eax, %r8d
    movl %r8d, %eax
    jmp .LminInsertionsout
.LminInsertionstriv:
    xorl %eax, %eax
.LminInsertionsout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

