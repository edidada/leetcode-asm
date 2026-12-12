# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1218. Longest Arithmetic Subsequence of Given Difference
    # int longestSubsequence(int* arr, int arrSize, int difference)
    #
    # dp[v] = 以值 v 结尾的最长等差子序列长度。
    # 顺序扫描：dp[arr[i]] = dp[arr[i]-difference] + 1（查不到就当 0）。
    # 值域 [-1e4, 1e4]，用偏移数组直接寻址。
    .bss
    .balign 8
ls_dp:
    .zero 40015 * 4
    .text
    .globl longestSubsequence
longestSubsequence:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %rbx  # arr
    movl %esi, %r12d  # n
    movslq %edx, %r13  # difference
    leaq ls_dp(%rip), %rdi
    movl $40015, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %r8d, %r8d  # 答案
    xorl %ecx, %ecx
.LlongestSubsequencel:
    cmpl %r12d, %ecx
    jge .LlongestSubsequenced
    movslq %ecx, %r9
    movslq (%rbx,%r9,4), %rax  # v
    movq %rax, %r10
    subq %r13, %r10  # prev
    movl $1, %edx
    cmpq $-20005, %r10
    jl .LlongestSubsequencenoprev
    cmpq $20005, %r10
    jg .LlongestSubsequencenoprev
    leaq ls_dp(%rip), %r11
    addq $20005, %r10
    movl (%r11,%r10,4), %edx
    incl %edx
.LlongestSubsequencenoprev:
    leaq ls_dp(%rip), %r11
    addq $20005, %rax
    cmpl (%r11,%rax,4), %edx
    jle .LlongestSubsequencestore
    movl %edx, (%r11,%rax,4)
.LlongestSubsequencestore:
    cmpl %r8d, %edx
    jle .LlongestSubsequencen
    movl %edx, %r8d
.LlongestSubsequencen:
    incl %ecx
    jmp .LlongestSubsequencel
.LlongestSubsequenced:
    movl %r8d, %eax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

