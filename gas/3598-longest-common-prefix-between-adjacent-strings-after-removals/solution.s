# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3598. Longest Common Prefix Between Adjacent Strings After Removals
    # int *longestCommonPrefix(char **words, int wordsSize, int *returnSize)
    # 先预处理相邻字符串的 LCP，再用前缀/后缀最大值回答每次删除。
    # 删除 i 后，候选答案来自：
    #   1) 原数组中 i 左侧的相邻对（前缀最大值）
    #   2) 原数组中 i 右侧的相邻对（后缀最大值）
    #   3) 新的相邻对 (i-1, i+1)
    #
    # System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = returnSize
    .bss
    .balign 8
lcp:
    .zero 100005 * 4
pre:
    .zero 100005 * 4
suf:
    .zero 100005 * 4
out:
    .zero 100005 * 4
    .text
    .globl longestCommonPrefix
longestCommonPrefix:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # words
    movl %esi, %r12d  # n
    movq %rdx, %r13  # returnSize
    leaq lcp(%rip), %r14
    leaq pre(%rip), %r15
    leaq suf(%rip), %rbp
    movl %r12d, %r9d
    decl %r9d  # n - 1
    # lcp[i] = LCP(words[i], words[i+1])
    xorl %ecx, %ecx
.LlongestCommonPrefixlcp_loop:
    cmpl %r9d, %ecx
    jge .LlongestCommonPrefixlcp_done
    movq (%rbx,%rcx,8), %rsi
    leal 1(%rcx), %eax
    movq (%rbx,%rax,8), %rdi
    xorl %edx, %edx
.LlongestCommonPrefixchar_loop:
    movb (%rsi,%rdx,1), %al
    movb (%rdi,%rdx,1), %r8b
    cmpb %r8b, %al
    jne .LlongestCommonPrefixchar_done
    testb %al, %al
    je .LlongestCommonPrefixchar_done
    incl %edx
    jmp .LlongestCommonPrefixchar_loop
.LlongestCommonPrefixchar_done:
    movl %edx, (%r14,%rcx,4)
    incl %ecx
    jmp .LlongestCommonPrefixlcp_loop
.LlongestCommonPrefixlcp_done:
    # pre[i] = max(lcp[0..i])，越界位置按 0 处理
    xorl %ecx, %ecx
    xorl %eax, %eax
.LlongestCommonPrefixpre_loop:
    cmpl %r12d, %ecx
    jge .LlongestCommonPrefixpre_done
    xorl %edx, %edx
    cmpl %r9d, %ecx
    jge .LlongestCommonPrefixpre_cmp
    movl (%r14,%rcx,4), %edx
.LlongestCommonPrefixpre_cmp:
    cmpl %eax, %edx
    jle .LlongestCommonPrefixpre_store
    movl %edx, %eax
.LlongestCommonPrefixpre_store:
    movl %eax, (%r15,%rcx,4)
    incl %ecx
    jmp .LlongestCommonPrefixpre_loop
.LlongestCommonPrefixpre_done:
    # suf[i] = max(lcp[i..n-2])
    movl %r12d, %ecx
    decl %ecx
    xorl %eax, %eax
.LlongestCommonPrefixsuf_loop:
    testl %ecx, %ecx
    js .LlongestCommonPrefixsuf_done
    xorl %edx, %edx
    cmpl %r9d, %ecx
    jge .LlongestCommonPrefixsuf_cmp
    movl (%r14,%rcx,4), %edx
.LlongestCommonPrefixsuf_cmp:
    cmpl %eax, %edx
    jle .LlongestCommonPrefixsuf_store
    movl %edx, %eax
.LlongestCommonPrefixsuf_store:
    movl %eax, (%rbp,%rcx,4)
    decl %ecx
    jmp .LlongestCommonPrefixsuf_loop
.LlongestCommonPrefixsuf_done:
    leaq out(%rip), %r8
    xorl %ecx, %ecx
.LlongestCommonPrefixres_loop:
    cmpl %r12d, %ecx
    jge .LlongestCommonPrefixres_done
    xorl %eax, %eax  # best = 0
    # 左侧相邻对: pre[i-2]
    leal -2(%rcx), %edx
    testl %edx, %edx
    js .LlongestCommonPrefixno_pre
    movl (%r15,%rdx,4), %eax
.LlongestCommonPrefixno_pre:
    # 右侧相邻对: suf[i+1]
    leal 1(%rcx), %edx
    cmpl %r9d, %edx
    jg .LlongestCommonPrefixno_suf
    movl (%rbp,%rdx,4), %r10d
    cmpl %eax, %r10d
    jle .LlongestCommonPrefixno_suf
    movl %r10d, %eax
.LlongestCommonPrefixno_suf:
    # 新相邻对 words[i-1] 与 words[i+1]
    testl %ecx, %ecx
    jz .LlongestCommonPrefixstore
    leal 1(%rcx), %edx
    cmpl %r9d, %edx
    jge .LlongestCommonPrefixstore
    movq -8(%rbx,%rcx,8), %rsi
    movq (%rbx,%rdx,8), %rdi
    xorl %edx, %edx
.LlongestCommonPrefixcross_loop:
    movb (%rsi,%rdx,1), %r10b
    movb (%rdi,%rdx,1), %r11b
    cmpb %r11b, %r10b
    jne .LlongestCommonPrefixcross_done
    testb %r10b, %r10b
    je .LlongestCommonPrefixcross_done
    incl %edx
    jmp .LlongestCommonPrefixcross_loop
.LlongestCommonPrefixcross_done:
    cmpl %eax, %edx
    jle .LlongestCommonPrefixstore
    movl %edx, %eax
.LlongestCommonPrefixstore:
    movl %eax, (%r8,%rcx,4)
    incl %ecx
    jmp .LlongestCommonPrefixres_loop
.LlongestCommonPrefixres_done:
    movl %r12d, (%r13)
    movq %r8, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

