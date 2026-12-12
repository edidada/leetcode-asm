# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3738. Longest Non-Decreasing Subarray After Replacing At Most One Element
    # int longestSubarray(int* nums, int numsSize)
    #
    .bss
    .balign 4
ln8:
    .zero 100005 * 4
rn8:
    .zero 100005 * 4
    .text
    .globl longestSubarray
longestSubarray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    testl %r13d, %r13d
    jnz .LlongestSubarraygo
    xorl %eax, %eax
    jmp .LlongestSubarrayret
.LlongestSubarraygo:
    leaq ln8(%rip), %r14
    leaq rn8(%rip), %r15
    movl $1, (%r14)
    movl $1, %ecx
.LlongestSubarrayll:
    cmpl %r13d, %ecx
    jge .LlongestSubarraylld
    movslq %ecx, %rax
    movslq (%r12,%rax,4), %rdx
    movl %ecx, %eax
    decl %eax
    movslq %eax, %rax
    movslq (%r12,%rax,4), %r8
    cmpq %rdx, %r8
    jg .LlongestSubarrayl1
    movslq %ecx, %rax
    movl -4(%r14,%rax,4), %edx
    incl %edx
    movl %edx, (%r14,%rax,4)
    jmp .LlongestSubarrayln
.LlongestSubarrayl1:
    movslq %ecx, %rax
    movl $1, (%r14,%rax,4)
.LlongestSubarrayln:
    incl %ecx
    jmp .LlongestSubarrayll
.LlongestSubarraylld:
    movl %r13d, %eax
    decl %eax
    movslq %eax, %rax
    movl $1, (%r15,%rax,4)
    movl %r13d, %ecx
    subl $2, %ecx
.LlongestSubarrayrl:
    testl %ecx, %ecx
    js .LlongestSubarrayrld
    movslq %ecx, %rax
    movslq (%r12,%rax,4), %rdx
    leal 1(%ecx), %r8d
    movslq %r8d, %r8
    movslq (%r12,%r8,4), %r9
    cmpq %r9, %rdx
    jg .LlongestSubarrayr1
    movl (%r15,%r8,4), %edx
    incl %edx
    movl %edx, (%r15,%rax,4)
    jmp .LlongestSubarrayrn
.LlongestSubarrayr1:
    movl $1, (%r15,%rax,4)
.LlongestSubarrayrn:
    decl %ecx
    jmp .LlongestSubarrayrl
.LlongestSubarrayrld:
    movl $1, %ebx
    xorl %ebp, %ebp
.LlongestSubarrayel:
    cmpl %r13d, %ebp
    jge .LlongestSubarrayeld
    movl $1, %r8d
    testl %ebp, %ebp
    jz .LlongestSubarrayno1
    movslq %ebp, %rax
    movl -4(%r14,%rax,4), %edx
    incl %edx
    movl %edx, %r8d
.LlongestSubarrayno1:
    movl %r13d, %eax
    decl %eax
    cmpl %eax, %ebp
    jge .LlongestSubarrayno2
    movslq %ebp, %rax
    movl 4(%r15,%rax,4), %edx
    incl %edx
    cmpl %r8d, %edx
    jle .LlongestSubarrayno2
    movl %edx, %r8d
.LlongestSubarrayno2:
    testl %ebp, %ebp
    jz .LlongestSubarrayno3
    movl %r13d, %eax
    decl %eax
    cmpl %eax, %ebp
    jge .LlongestSubarrayno3
    movslq %ebp, %rax
    movslq -4(%r12,%rax,4), %rdx
    movslq 4(%r12,%rax,4), %r9
    cmpq %r9, %rdx
    jg .LlongestSubarrayno3
    movl -4(%r14,%rax,4), %edx
    addl 4(%r15,%rax,4), %edx
    incl %edx
    cmpl %r8d, %edx
    jle .LlongestSubarrayno3
    movl %edx, %r8d
.LlongestSubarrayno3:
    cmpl %ebx, %r8d
    jle .LlongestSubarrayen
    movl %r8d, %ebx
.LlongestSubarrayen:
    incl %ebp
    jmp .LlongestSubarrayel
.LlongestSubarrayeld:
    movl %ebx, %eax
.LlongestSubarrayret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

