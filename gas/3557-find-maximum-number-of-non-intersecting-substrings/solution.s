# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3557. Find Maximum Number of Non-Intersecting Substrings
    # int maxSubstrings(char *word)
    # dp[i] = 前 i+1 个字符中最多能选出多少个互不相交的合法子串。
    # 合法子串要求首尾字符相同且长度 >= 4。
    # 转移：dp[i] = max(dp[i-1], 1 + best[word[i]])，
    # 其中 best[c] 是在所有满足 j <= i-3 的位置 j（word[j] == c）上的
    # max(dp[j-1])（j == 0 时取 0）。按 i 递增把 j = i-3 加入 best。
    #
    # System V AMD64 ABI: rdi = word, 返回值 eax
    .bss
    .balign 4
ns_dp:
    .zero 100005 * 4
ns_best:
    .zero 26 * 4
    .text
    .globl maxSubstrings
maxSubstrings:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # word
    xorl %r13d, %r13d
.LmaxSubstringslen:
    cmpb $0, (%r12,%r13,1)
    je .LmaxSubstringslen_done
    incl %r13d
    jmp .LmaxSubstringslen
.LmaxSubstringslen_done:
    testl %r13d, %r13d
    jz .LmaxSubstringszero
    leaq ns_dp(%rip), %r14
    leaq ns_best(%rip), %r15
    xorl %ecx, %ecx
.LmaxSubstringsinit_best:
    movl $-1, (%r15,%rcx,4)
    incl %ecx
    cmpl $26, %ecx
    jl .LmaxSubstringsinit_best
    xorl %ebx, %ebx  # i
    xorl %eax, %eax  # dp[i-1]
.LmaxSubstringsi_loop:
    cmpl %r13d, %ebx
    jge .LmaxSubstringsdone
    # 把 j = i - 3 加入 best（此时长度至少为 4）
    movl %ebx, %edx
    subl $3, %edx
    js .LmaxSubstringsno_add
    movzbl (%r12,%rdx,1), %ecx
    subl $97, %ecx
    xorl %r8d, %r8d
    testl %edx, %edx
    jz .LmaxSubstringshave_val
    movl -4(%r14,%rdx,4), %r8d
.LmaxSubstringshave_val:
    cmpl (%r15,%rcx,4), %r8d
    jle .LmaxSubstringsno_add
    movl %r8d, (%r15,%rcx,4)
.LmaxSubstringsno_add:
    movl %eax, %r9d  # 不选当前字符
    movzbl (%r12,%rbx,1), %ecx
    subl $97, %ecx
    movl (%r15,%rcx,4), %r8d
    testl %r8d, %r8d
    js .LmaxSubstringsstore
    incl %r8d  # 选一个以 i 结尾的合法子串
    cmpl %r9d, %r8d
    jle .LmaxSubstringsstore
    movl %r8d, %r9d
.LmaxSubstringsstore:
    movl %r9d, (%r14,%rbx,4)
    movl %r9d, %eax
    incl %ebx
    jmp .LmaxSubstringsi_loop
.LmaxSubstringsdone:
    movl -4(%r14,%r13,4), %eax
    jmp .LmaxSubstringsret
.LmaxSubstringszero:
    xorl %eax, %eax
.LmaxSubstringsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

