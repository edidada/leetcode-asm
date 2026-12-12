# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1048. Longest String Chain
    # int longestStrChain(char** words, int wordsSize)
    #
    # 按长度排序后做 DP：dp[i] = 1 + max(dp[j])，其中 len[j] = len[i]-1 且 words[j] 是
    # words[i] 删去一个字符得到的子序列。
    .bss
    .balign 4
lp_len:
    .zero 1024 * 4
lp_ord:
    .zero 1024 * 4
lp_dp:
    .zero 1024 * 4
    .text
    # lp_sub(rdi=短串, rsi=长串) 判断短串是否为长串的子序列 -> eax
lp_sub:
    xorl %ecx, %ecx
    xorl %edx, %edx
.Llp_subl:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    jz .Llp_subyes
    movzbl (%rsi,%rdx,1), %r11d
    testl %r11d, %r11d
    jz .Llp_subno
    cmpl %r11d, %eax
    jne .Llp_subskip
    incl %ecx
.Llp_subskip:
    incl %edx
    jmp .Llp_subl
.Llp_subyes:
    movl $1, %eax
    ret
.Llp_subno:
    xorl %eax, %eax
    ret
    .globl longestStrChain
longestStrChain:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq lp_len(%rip), %r13
    leaq lp_ord(%rip), %r14
    leaq lp_dp(%rip), %r15
    xorl %r8d, %r8d
.LlongestStrChainlen:
    cmpl %r12d, %r8d
    jge .LlongestStrChainlend
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %ecx, %ecx
.LlongestStrChainc:
    cmpb $0, (%rsi,%rcx,1)
    je .LlongestStrChaincd
    incl %ecx
    jmp .LlongestStrChainc
.LlongestStrChaincd:
    movslq %r8d, %rax
    movl %ecx, (%r13,%rax,4)
    movl %r8d, (%r14,%rax,4)
    incl %r8d
    jmp .LlongestStrChainlen
.LlongestStrChainlend:
    movl $1, %r8d
.LlongestStrChains:
    cmpl %r12d, %r8d
    jge .LlongestStrChainsd
    movslq %r8d, %rax
    movl (%r14,%rax,4), %r9d
    movslq %r9d, %rcx
    movl (%r13,%rcx,4), %r10d
    movl %r8d, %ecx
    decl %ecx
.LlongestStrChainsi:
    testl %ecx, %ecx
    js .LlongestStrChainsip
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edx
    movslq %edx, %rax
    movl (%r13,%rax,4), %r11d
    cmpl %r10d, %r11d
    jle .LlongestStrChainsip
    movslq %ecx, %rax
    movl %edx, 4(%r14,%rax,4)
    decl %ecx
    jmp .LlongestStrChainsi
.LlongestStrChainsip:
    incl %ecx
    movslq %ecx, %rcx
    movl %r9d, (%r14,%rcx,4)
    incl %r8d
    jmp .LlongestStrChains
.LlongestStrChainsd:
    xorl %ebp, %ebp
    xorl %r8d, %r8d
.LlongestStrChaini:
    cmpl %r12d, %r8d
    jge .LlongestStrChainid
    movslq %r8d, %rax
    movl $1, (%r15,%rax,4)
    xorl %r9d, %r9d
.LlongestStrChainj:
    cmpl %r8d, %r9d
    jge .LlongestStrChainjd
    movslq %r9d, %rax
    movl (%r14,%rax,4), %edx
    movslq %edx, %rcx
    movl (%r13,%rcx,4), %r10d
    incl %r10d
    movslq %r8d, %rax
    movl (%r14,%rax,4), %edx
    movslq %edx, %rcx
    cmpl (%r13,%rcx,4), %r10d
    jne .LlongestStrChainjn
    movslq %r9d, %rax
    movl (%r14,%rax,4), %edx
    movslq %r8d, %rax
    movl (%r14,%rax,4), %ecx
    movslq %edx, %rax
    movq (%rbx,%rax,8), %rdi
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rsi
    call lp_sub
    testl %eax, %eax
    jz .LlongestStrChainjn
    movslq %r9d, %rax
    movl (%r15,%rax,4), %r10d
    incl %r10d
    movslq %r8d, %rax
    cmpl (%r15,%rax,4), %r10d
    jle .LlongestStrChainjn
    movl %r10d, (%r15,%rax,4)
.LlongestStrChainjn:
    incl %r9d
    jmp .LlongestStrChainj
.LlongestStrChainjd:
    movslq %r8d, %rax
    movl (%r15,%rax,4), %eax
    cmpl %ebp, %eax
    jle .LlongestStrChainin
    movl %eax, %ebp
.LlongestStrChainin:
    incl %r8d
    jmp .LlongestStrChaini
.LlongestStrChainid:
    movl %ebp, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

