# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1202. Smallest String With Swaps
    # char* smallestStringWithSwaps(char* s, int** pairs, int pairsSize, int* pairsColSize)
    #
    # 能互相交换的下标构成连通块（并查集）。每个连通块内的字符可以任意重排，
    # 因此把块内字符按字典序升序填回块内的下标（下标升序）即得最小串。
    .bss
    .balign 8
sw_parent:
    .zero 100005 * 4
sw_cnt:
    .zero 2600130 * 4
    .text
    # edi = 下标 -> eax = 根（带路径压缩）
sw_find:
    leaq sw_parent(%rip), %rdx
    movl %edi, %eax
.Lsw_findw1:
    movl (%rdx,%rax,4), %ecx
    cmpl %eax, %ecx
    je .Lsw_findroot
    movl %ecx, %eax
    jmp .Lsw_findw1
.Lsw_findroot:
    movl %edi, %ecx
.Lsw_findw2:
    cmpl %eax, %ecx
    je .Lsw_finddone
    movl (%rdx,%rcx,4), %r8d
    movl %eax, (%rdx,%rcx,4)
    movl %r8d, %ecx
    jmp .Lsw_findw2
.Lsw_finddone:
    ret
    .globl smallestStringWithSwaps
smallestStringWithSwaps:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx  # s
    movq %rsi, (%rsp)  # pairs
    movl %edx, 8(%rsp)  # pairsSize
    call strlen@PLT
    movl %eax, %r12d  # n
    # 并查集初始化
    leaq sw_parent(%rip), %r13
    xorl %ecx, %ecx
.LsmallestStringWithSwapsi1:
    cmpl %r12d, %ecx
    jge .LsmallestStringWithSwapsi1d
    movl %ecx, (%r13,%rcx,4)
    incl %ecx
    jmp .LsmallestStringWithSwapsi1
.LsmallestStringWithSwapsi1d:
    # 合并
    movq (%rsp), %rsi
    movl 8(%rsp), %ecx
    xorl %r15d, %r15d
.LsmallestStringWithSwapsu1:
    cmpl %ecx, %r15d
    jge .LsmallestStringWithSwapsu1d
    movslq %r15d, %rax
    movq (%rsi,%rax,8), %rax
    movq %rsi, 16(%rsp)
    movl %ecx, 24(%rsp)
    movl (%rax), %edi
    movl 4(%rax), %ebp
    call sw_find
    movl %eax, %r14d  # ra
    movl %ebp, %edi
    call sw_find
    movq 16(%rsp), %rsi
    movl 24(%rsp), %ecx
    cmpl %eax, %r14d
    je .LsmallestStringWithSwapsun
    movl %eax, (%r13,%r14,4)
.LsmallestStringWithSwapsun:
    incl %r15d
    jmp .LsmallestStringWithSwapsu1
.LsmallestStringWithSwapsu1d:
    # 清空计数
    leaq sw_cnt(%rip), %r14
    movl %r12d, %eax
    imull $26, %eax
    movl %eax, %ecx
    xorl %eax, %eax
    movq %r14, %rdi
    rep stosl
    # 统计每个根下的字符
    xorl %r15d, %r15d
.LsmallestStringWithSwapsc1:
    cmpl %r12d, %r15d
    jge .LsmallestStringWithSwapsc1d
    movl %r15d, %edi
    call sw_find
    movl %eax, %ecx
    imull $26, %ecx
    movslq %r15d, %rdx
    movzbl (%rbx,%rdx,1), %eax
    subl $97, %eax
    addl %eax, %ecx
    movslq %ecx, %rcx
    incl (%r14,%rcx,4)
    incl %r15d
    jmp .LsmallestStringWithSwapsc1
.LsmallestStringWithSwapsc1d:
    # 按下标升序回填最小可用字符
    xorl %r15d, %r15d
.LsmallestStringWithSwapsf1:
    cmpl %r12d, %r15d
    jge .LsmallestStringWithSwapsf1d
    movl %r15d, %edi
    call sw_find
    imull $26, %eax
    movslq %eax, %rcx
    xorl %edx, %edx
.LsmallestStringWithSwapsf2:
    cmpl $0, (%r14,%rcx,4)
    jg .LsmallestStringWithSwapsf2d
    incl %edx
    incl %ecx
    jmp .LsmallestStringWithSwapsf2
.LsmallestStringWithSwapsf2d:
    decl (%r14,%rcx,4)
    addl $97, %edx
    movslq %r15d, %rax
    movb %dl, (%rbx,%rax,1)
    incl %r15d
    jmp .LsmallestStringWithSwapsf1
.LsmallestStringWithSwapsf1d:
    movq %rbx, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

