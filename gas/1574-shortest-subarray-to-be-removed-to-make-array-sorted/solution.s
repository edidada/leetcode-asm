# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1574. Shortest Subarray to be Removed to Make Array Sorted
    # int findLengthOfShortestSubarray(int* arr, int arrSize)
    .text
    .globl findLengthOfShortestSubarray
findLengthOfShortestSubarray:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    # 前缀
    xorl %ecx, %ecx
.LfindLengthOfShortestSubarrayp:
    movl %ecx, %eax
    incl %eax
    cmpl %r12d, %eax
    jge .LfindLengthOfShortestSubarraypd
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r8d
    movslq %eax, %rdx
    cmpl (%rbx,%rdx,4), %r8d
    jg .LfindLengthOfShortestSubarraypd
    incl %ecx
    jmp .LfindLengthOfShortestSubarrayp
.LfindLengthOfShortestSubarraypd:
    movl %ecx, %r13d
    incl %r13d  # 前缀长度
    cmpl %r12d, %r13d
    jne .LfindLengthOfShortestSubarraygo
    xorl %eax, %eax
    jmp .LfindLengthOfShortestSubarrayret
.LfindLengthOfShortestSubarraygo:
    movl %r12d, %ecx
    decl %ecx  # 后缀起点
.LfindLengthOfShortestSubarrays:
    testl %ecx, %ecx
    jle .LfindLengthOfShortestSubarraysd
    movl %ecx, %eax
    decl %eax
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r8d
    movslq %eax, %rdx
    cmpl (%rbx,%rdx,4), %r8d
    jl .LfindLengthOfShortestSubarraysd
    decl %ecx
    jmp .LfindLengthOfShortestSubarrays
.LfindLengthOfShortestSubarraysd:
    movl %ecx, %r14d  # 后缀起点
    # ans = min(n - p, s)
    movl %r12d, %eax
    subl %r13d, %eax
    cmpl %r14d, %eax
    jle .LfindLengthOfShortestSubarraym1
    movl %r14d, %eax
.LfindLengthOfShortestSubarraym1:
    movl %eax, %r15d
    xorl %ecx, %ecx  # i
    movl %r14d, %r8d  # j
.LfindLengthOfShortestSubarraytw:
    cmpl %r13d, %ecx
    jge .LfindLengthOfShortestSubarraytwd
    # while j<n && arr[j] < arr[i]: j++
.LfindLengthOfShortestSubarrayadv:
    cmpl %r12d, %r8d
    jge .LfindLengthOfShortestSubarrayadvd
    movslq %r8d, %rdx
    movl (%rbx,%rdx,4), %eax
    movslq %ecx, %rdx
    cmpl (%rbx,%rdx,4), %eax
    jge .LfindLengthOfShortestSubarrayadvd
    incl %r8d
    jmp .LfindLengthOfShortestSubarrayadv
.LfindLengthOfShortestSubarrayadvd:
    cmpl %r12d, %r8d
    jge .LfindLengthOfShortestSubarraytwd
    movl %r8d, %eax
    subl %ecx, %eax
    decl %eax
    cmpl %r15d, %eax
    jge .LfindLengthOfShortestSubarraynx2
    movl %eax, %r15d
.LfindLengthOfShortestSubarraynx2:
    incl %ecx
    jmp .LfindLengthOfShortestSubarraytw
.LfindLengthOfShortestSubarraytwd:
    movl %r15d, %eax
.LfindLengthOfShortestSubarrayret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

