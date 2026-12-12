# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1283. Find the Smallest Divisor Given a Threshold
    # int smallestDivisor(int* nums, int numsSize, int threshold)
    #
    # 答案单调：除数越大，sum(ceil(nums[i]/d)) 越小。在 [1, max(nums)] 上二分。
    .text
    .globl smallestDivisor
smallestDivisor:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    xorl %ecx, %ecx
    movl $1, %r14d
.LsmallestDivisormx:
    cmpl %r12d, %ecx
    jge .LsmallestDivisorbs
    movl (%rbx,%rcx,4), %eax
    cmpl %r14d, %eax
    jle .LsmallestDivisorn
    movl %eax, %r14d
.LsmallestDivisorn:
    incl %ecx
    jmp .LsmallestDivisormx
.LsmallestDivisorbs:
    movl $1, %r8d  # lo
    movl %r14d, %r9d  # hi
.LsmallestDivisorlp:
    cmpl %r9d, %r8d
    jge .LsmallestDivisorfin
    movl %r8d, %r15d
    addl %r9d, %r15d
    shrl $1, %r15d  # mid
    movl %r15d, %edi
    decl %edi  # mid-1
    xorl %r10d, %r10d
    xorl %ecx, %ecx
.LsmallestDivisorsm:
    cmpl %r12d, %ecx
    jge .LsmallestDivisorcmp
    movl (%rbx,%rcx,4), %eax
    addl %edi, %eax
    xorl %edx, %edx
    divl %r15d
    addl %eax, %r10d
    cmpl %r13d, %r10d
    jg .LsmallestDivisorbig
    incl %ecx
    jmp .LsmallestDivisorsm
.LsmallestDivisorcmp:
    movl %r15d, %r9d  # sum <= T，收缩上界
    jmp .LsmallestDivisorlp
.LsmallestDivisorbig:
    leal 1(%r15d), %r8d
    jmp .LsmallestDivisorlp
.LsmallestDivisorfin:
    movl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

