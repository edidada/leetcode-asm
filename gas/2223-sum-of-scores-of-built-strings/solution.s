# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2223. Sum of Scores of Built Strings
    # long long sumScores(char* s)
    #
    # score(s, i) 就是 s 与 s[i..] 的最长公共前缀长度，即 Z 函数；答案为 Σ z[i]。
    .bss
z23:
    .zero 100005 * 4
    .text
    .globl sumScores
sumScores:
    pushq %rbx
    xorl %eax, %eax
.LsumScoressl:
    cmpb $0, (%rdi,%rax,1)
    je .LsumScoressld
    incl %eax
    jmp .LsumScoressl
.LsumScoressld:
    movl %eax, %r9d  # n
    leaq z23(%rip), %rbx
    movl %r9d, (%rbx)  # z[0] = n
    xorl %r8d, %r8d  # l
    xorl %r10d, %r10d  # r
    movl $1, %ecx
.LsumScoresloop:
    cmpl %r9d, %ecx
    jge .LsumScoresdone
    xorl %eax, %eax
    cmpl %r10d, %ecx
    jge .LsumScoresextend
    movl %r10d, %edx
    subl %ecx, %edx  # r - i
    movl %ecx, %r11d
    subl %r8d, %r11d
    movslq %r11d, %r11
    movl (%rbx,%r11,4), %r11d  # z[i-l]
    cmpl %edx, %r11d
    jge .LsumScoresusei
    movl %r11d, %eax
    jmp .LsumScoresextend
.LsumScoresusei:
    movl %edx, %eax
.LsumScoresextend:
    movl %ecx, %edx
    addl %eax, %edx
.LsumScorescmp:
    cmpl %r9d, %edx
    jge .LsumScorescmpd
    movslq %eax, %r11
    movzbl (%rdi,%r11,1), %esi
    movslq %edx, %r11
    movzbl (%rdi,%r11,1), %r11d
    cmpl %r11d, %esi
    jne .LsumScorescmpd
    incl %eax
    incl %edx
    jmp .LsumScorescmp
.LsumScorescmpd:
    movslq %ecx, %r11
    movl %eax, (%rbx,%r11,4)
    movl %ecx, %edx
    addl %eax, %edx
    cmpl %r10d, %edx
    jle .LsumScoresnxt
    movl %ecx, %r8d
    movl %edx, %r10d
.LsumScoresnxt:
    incl %ecx
    jmp .LsumScoresloop
.LsumScoresdone:
    xorq %rax, %rax
    xorl %ecx, %ecx
.LsumScoressum:
    cmpl %r9d, %ecx
    jge .LsumScoressumd
    movslq %ecx, %rdx
    movslq (%rbx,%rdx,4), %r11
    addq %r11, %rax
    incl %ecx
    jmp .LsumScoressum
.LsumScoressumd:
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

