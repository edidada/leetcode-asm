# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1310. XOR Queries of a Subarray
    # int* xorQueries(int* arr, int arrSize, int** queries, int queriesSize,
    #                 int* queriesColSize, int* returnSize)
    #
    # 前缀异或：pre[0]=0, pre[i+1]=pre[i]^arr[i]，则区间 [l,r] 的异或和为 pre[r+1]^pre[l]。
    .bss
    .balign 16
pre10:
    .zero 30001 * 4
    .text
    .globl xorQueries
xorQueries:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, (%rsp)  # queries
    movl %ecx, %r13d  # queriesSize
    movq %r9, 8(%rsp)  # returnSize
    leaq pre10(%rip), %r11
    movl $0, (%r11)
    xorl %ecx, %ecx
.LxorQueriespx:
    cmpl %r12d, %ecx
    jge .LxorQueriesmk
    movl (%rbx,%rcx,4), %eax
    movl (%r11,%rcx,4), %edx
    xorl %edx, %eax
    movl %eax, 4(%r11,%rcx,4)
    incl %ecx
    jmp .LxorQueriespx
.LxorQueriesmk:
    movl %r13d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %r14
    movq 8(%rsp), %rdx
    movl %r13d, (%rdx)
    xorl %r15d, %r15d
.LxorQueriesql:
    cmpl %r13d, %r15d
    jge .LxorQueriesdone
    movq (%rsp), %rdx
    movq (%rdx,%r15,8), %rax
    movl (%rax), %ecx
    movl 4(%rax), %edx
    leaq pre10(%rip), %r11
    movl 4(%r11,%rdx,4), %eax
    movl (%r11,%rcx,4), %r8d
    xorl %r8d, %eax
    movl %eax, (%r14,%r15,4)
    incl %r15d
    jmp .LxorQueriesql
.LxorQueriesdone:
    movq %r14, %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

