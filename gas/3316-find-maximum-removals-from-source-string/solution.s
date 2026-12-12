# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3316. Find Maximum Removals From Source String
    # int maxRemovals(char *source, char *pattern, int *targetIndices, int targetIndicesSize)
    # 一维 DP 滚动数组：dp[j] 表示匹配了 pattern 前 j 个字符时最多删除的字符数。
    # 从后往前更新，匹配可选择“跳过/删除当前字符”或“用当前字符匹配 pattern[j-1]”。
    #
    # System V AMD64 ABI: rdi = source, rsi = pattern, rdx = targetIndices,
    #                     ecx = targetIndicesSize
    .bss
    .balign 4
t3316_removable:
    .zero 5005 * 1
t3316_dp:
    .zero 5005 * 4
    .text
    .globl maxRemovals
maxRemovals:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # source
    movq %rsi, %r13  # pattern
    movq %rdx, %r14  # targetIndices
    movl %ecx, %r15d  # targetIndicesSize
    # 计算 source 长度 -> ebx
    xorl %ebx, %ebx
.LmaxRemovalsslen:
    cmpb $0, (%r12,%rbx,1)
    je .LmaxRemovalsslen_done
    incl %ebx
    jmp .LmaxRemovalsslen
.LmaxRemovalsslen_done:
    # 计算 pattern 长度 -> ebp
    xorl %ebp, %ebp
.LmaxRemovalsplen:
    cmpb $0, (%r13,%rbp,1)
    je .LmaxRemovalsplen_done
    incl %ebp
    jmp .LmaxRemovalsplen
.LmaxRemovalsplen_done:
    # 清空可删除标记
    leaq t3316_removable(%rip), %r8
    movq %r8, %rdi
    xorl %eax, %eax
    movl %ebx, %ecx
    rep stosb
    # 标记 targetIndices
    xorl %ecx, %ecx
.LmaxRemovalsmark:
    cmpl %r15d, %ecx
    jge .LmaxRemovalsinit_dp
    movslq (%r14,%rcx,4), %rax
    movb $1, (%r8,%rax,1)
    incl %ecx
    jmp .LmaxRemovalsmark
    # dp[0] = 0，其余为负无穷
.LmaxRemovalsinit_dp:
    leaq t3316_dp(%rip), %r9
    movl $0, (%r9)
    movl $1, %ecx
.LmaxRemovalsinit:
    cmpl %ebp, %ecx
    jg .LmaxRemovalsrows
    movl $-1000000, (%r9,%rcx,4)
    incl %ecx
    jmp .LmaxRemovalsinit
.LmaxRemovalsrows:
    movl $1, %r10d  # i
.LmaxRemovalsrowloop:
    cmpl %ebx, %r10d
    jg .LmaxRemovalsfinish
    movzbl -1(%r12,%r10,1), %eax  # 当前字符
    movzbl -1(%r8,%r10,1), %r11d  # 是否可删除
    movl %r10d, %edx
    cmpl %ebp, %edx
    jle .LmaxRemovalsjmax_ok
    movl %ebp, %edx
.LmaxRemovalsjmax_ok:
.LmaxRemovalsjloop:
    testl %edx, %edx
    js .LmaxRemovalsnext_row
    movl (%r9,%rdx,4), %esi
    addl %r11d, %esi  # 跳过（若可删除则删除）
    testl %edx, %edx
    jz .LmaxRemovalsstore
    movzbl -1(%r13,%rdx,1), %ecx
    cmpl %eax, %ecx
    jne .LmaxRemovalsstore
    movl -4(%r9,%rdx,4), %ecx
    cmpl %esi, %ecx
    jle .LmaxRemovalsstore
    movl %ecx, %esi
.LmaxRemovalsstore:
    movl %esi, (%r9,%rdx,4)
    decl %edx
    jmp .LmaxRemovalsjloop
.LmaxRemovalsnext_row:
    incl %r10d
    jmp .LmaxRemovalsrowloop
.LmaxRemovalsfinish:
    movl (%r9,%rbp,4), %eax
    testl %eax, %eax
    jns .LmaxRemovalsfin
    xorl %eax, %eax
.LmaxRemovalsfin:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

