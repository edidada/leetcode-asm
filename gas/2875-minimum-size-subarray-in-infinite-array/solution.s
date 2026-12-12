# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2875. Minimum Size Subarray in Infinite Array
    # int minSizeSubarray(int* nums, int numsSize, int target)
    #
    .text
    .globl minSizeSubarray
minSizeSubarray:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movslq %esi, %r12  # n
    movslq %edx, %r15  # target
    xorq %r14, %r14  # S
    xorl %ecx, %ecx
.LminSizeSubarrays:
    cmpq %r12, %rcx
    jge .LminSizeSubarraysd
    movslq (%rbx,%rcx,4), %rax
    addq %rax, %r14
    incq %rcx
    jmp .LminSizeSubarrays
.LminSizeSubarraysd:
    testq %r14, %r14
    jnz .LminSizeSubarraynz
    testq %r15, %r15
    jnz .LminSizeSubarraym1a
    xorl %eax, %eax
    jmp .LminSizeSubarrayret
.LminSizeSubarraym1a:
    movl $-1, %eax
    jmp .LminSizeSubarrayret
.LminSizeSubarraynz:
    movq %r15, %rax
    cqo 
    idivq %r14  # rax = q, rdx = r
    movq %rax, %r15  # q
    movq %rdx, %r11  # r
    testq %r11, %r11
    jnz .LminSizeSubarraysearch
    imulq %r12, %rax
    jmp .LminSizeSubarrayret
.LminSizeSubarraysearch:
    xorq %r10, %r10  # 窗口和
    xorl %r8d, %r8d  # left
    xorl %r9d, %r9d  # right
    movq %r12, %r13
    addq %r13, %r13  # 2n
    movq $-1, %rsi  # best
.LminSizeSubarrayrl:
    cmpq %r13, %r9
    jge .LminSizeSubarrayse
    movq %r9, %rdx
    cmpq %r12, %rdx
    jl .LminSizeSubarrayiok
    subq %r12, %rdx
.LminSizeSubarrayiok:
    movslq (%rbx,%rdx,4), %rax
    addq %rax, %r10
.LminSizeSubarraysh:
    cmpq %r11, %r10
    jle .LminSizeSubarraychk
    movq %r8, %rdx
    cmpq %r12, %rdx
    jl .LminSizeSubarraylok
    subq %r12, %rdx
.LminSizeSubarraylok:
    movslq (%rbx,%rdx,4), %rax
    subq %rax, %r10
    incl %r8d
    jmp .LminSizeSubarraysh
.LminSizeSubarraychk:
    cmpq %r11, %r10
    jne .LminSizeSubarraynx
    movq %r9, %rax
    subq %r8, %rax
    incq %rax
    cmpq $0, %rsi
    jl .LminSizeSubarraysetb
    cmpq %rsi, %rax
    jge .LminSizeSubarraynx
.LminSizeSubarraysetb:
    movq %rax, %rsi
.LminSizeSubarraynx:
    incq %r9
    jmp .LminSizeSubarrayrl
.LminSizeSubarrayse:
    cmpq $0, %rsi
    jl .LminSizeSubarraym1b
    movq %r15, %rax
    imulq %r12, %rax
    addq %rsi, %rax
    jmp .LminSizeSubarrayret
.LminSizeSubarraym1b:
    movl $-1, %eax
.LminSizeSubarrayret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

