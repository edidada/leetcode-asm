# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3412. Find Mirror Score of a String
    # long long calculateScore(char *s)
    # 从左到右扫描，每个字母维护一个“未被使用位置”的栈。
    # 遇到 s[i] 时，若它的镜像字母（'a'+'z'-c）栈非空，就弹出最近的 j，
    # 得分加上 i - j；否则把 i 压入当前字母的栈。
    # 栈用「单链表」实现：top[26] 记录栈顶位置，prev[i] 记录同字母的下一个位置。
    #
    # System V AMD64 ABI: rdi = s
    .bss
    .balign 4
fs_top:
    .zero 26 * 4
fs_prev:
    .zero 100005 * 4
    .text
    .globl calculateScore
calculateScore:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r15  # s
    xorl %eax, %eax
.LcalculateScoreslen:
    cmpb $0, (%r15,%rax,1)
    je .LcalculateScoreslen_done
    incl %eax
    jmp .LcalculateScoreslen
.LcalculateScoreslen_done:
    movl %eax, %r12d  # n
    leaq fs_top(%rip), %r8
    xorl %ecx, %ecx
.LcalculateScorect:
    cmpl $26, %ecx
    jge .LcalculateScorect_done
    movl $-1, (%r8,%rcx,4)
    incl %ecx
    jmp .LcalculateScorect
.LcalculateScorect_done:
    leaq fs_prev(%rip), %r9
    xorl %ecx, %ecx
.LcalculateScorecp:
    cmpl %r12d, %ecx
    jge .LcalculateScorecp_done
    movl $0, (%r9,%rcx,4)
    incl %ecx
    jmp .LcalculateScorecp
.LcalculateScorecp_done:
    xorq %r13, %r13  # 得分
    xorl %ebx, %ebx  # i
.LcalculateScoreloop:
    cmpl %r12d, %ebx
    jge .LcalculateScoredone
    movzbl (%r15,%rbx,1), %eax
    movl %eax, %r10d
    subl $97, %r10d  # 当前字母下标
    movl $122, %r11d
    subl %eax, %r11d  # 镜像字母下标
    movl (%r8,%r11,4), %ecx
    testl %ecx, %ecx
    js .LcalculateScorepush
    movl %ebx, %eax
    subl %ecx, %eax
    movslq %eax, %rax
    addq %rax, %r13
    movl (%r9,%rcx,4), %edx
    movl %edx, (%r8,%r11,4)
    jmp .LcalculateScorenext
.LcalculateScorepush:
    movl %ecx, (%r9,%rbx,4)
    movl %ebx, (%r8,%r10,4)
.LcalculateScorenext:
    incl %ebx
    jmp .LcalculateScoreloop
.LcalculateScoredone:
    movq %r13, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

