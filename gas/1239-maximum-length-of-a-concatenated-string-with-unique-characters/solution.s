# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1239. Maximum Length of a Concatenated String with Unique Characters
    # int maxLength(char** arr, int arrSize)
    #
    # 每个字符串压成 26 位掩码（自身有重复字母则记为 0，不可用），
    # 然后 DFS 枚举「选/不选」，选的时候要求与已有掩码无交集。
    .bss
    .balign 16
w_mask:
    .zero 64 * 4
w_len:
    .zero 64 * 4
n_all:
    .zero 1 * 4
best39:
    .zero 1 * 4
    .text
    .globl maxLength
maxLength:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # arr
    movl %esi, %r12d  # n
    movl %esi, n_all(%rip)
    movl $0, best39(%rip)
    leaq w_mask(%rip), %r14
    leaq w_len(%rip), %r15
    xorl %r13d, %r13d
.LmaxLengthpre:
    cmpl %r12d, %r13d
    jge .LmaxLengthgo
    movq (%rbx,%r13,8), %rsi  # s
    xorl %r8d, %r8d  # mask
    xorl %ecx, %ecx  # len
.LmaxLengthsl:
    movzbl (%rsi,%rcx,1), %eax
    testl %eax, %eax
    jz .LmaxLengthsld
    subl $97, %eax
    btsl %eax, %r8d
    jc .LmaxLengthdup
    incl %ecx
    jmp .LmaxLengthsl
.LmaxLengthdup:
    xorl %r8d, %r8d
.LmaxLengthsld:
    movl %r8d, (%r14,%r13,4)
    movl %ecx, (%r15,%r13,4)
    incl %r13d
    jmp .LmaxLengthpre
.LmaxLengthgo:
    xorl %edi, %edi
    xorl %esi, %esi
    xorl %edx, %edx
    call dfs
    movl best39(%rip), %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # void dfs(int idx, int mask, int len)
dfs:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %ebx
    movl %esi, %r12d
    movl %edx, %r13d
    cmpl n_all(%rip), %ebx
    jge .Ldfsupd
    leal 1(%rbx), %edi
    movl %r12d, %esi
    movl %r13d, %edx
    call dfs
    leaq w_mask(%rip), %rcx
    movl (%rcx,%rbx,4), %eax
    testl %eax, %eax
    jz .Ldfsdone
    testl %eax, %r12d
    jnz .Ldfsdone
    orl %eax, %r12d
    leaq w_len(%rip), %rcx
    addl (%rcx,%rbx,4), %r13d
    leal 1(%rbx), %edi
    movl %r12d, %esi
    movl %r13d, %edx
    call dfs
    jmp .Ldfsdone
.Ldfsupd:
    movl %r13d, %eax
    cmpl best39(%rip), %eax
    jle .Ldfsdone
    movl %eax, best39(%rip)
.Ldfsdone:
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

