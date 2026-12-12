# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2962. Count Subarrays Where Max Element Appears at Least K Times
    # long long countSubarrays(int* nums, int numsSize, int k)
    #
    .text
    .globl countSubarrays
countSubarrays:
    pushq %rbx
    movl %edx, %ebx
    xorl %r8d, %r8d
    xorl %ecx, %ecx
.LcountSubarraysmx:
    cmpl %esi, %ecx
    jge .LcountSubarraysmxd
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %r11d
    cmpl %r8d, %r11d
    jle .LcountSubarraysmxn
    movl %r11d, %r8d
.LcountSubarraysmxn:
    incl %ecx
    jmp .LcountSubarraysmx
.LcountSubarraysmxd:
    xorl %eax, %eax
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    xorl %ecx, %ecx
.LcountSubarraysl:
    cmpl %esi, %ecx
    jge .LcountSubarraysld
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %r11d
    cmpl %r8d, %r11d
    jne .LcountSubarrayssh
    incl %r9d
.LcountSubarrayssh:
    cmpl %ebx, %r9d
    jl .LcountSubarraysnx
.LcountSubarraysw:
    movslq %r10d, %rdx
    movl (%rdi,%rdx,4), %r11d
    cmpl %r8d, %r11d
    jne .LcountSubarraysw1
    decl %r9d
.LcountSubarraysw1:
    incl %r10d
    movl %esi, %edx
    subl %ecx, %edx
    movslq %edx, %rdx
    addq %rdx, %rax
    cmpl %ebx, %r9d
    jge .LcountSubarraysw
.LcountSubarraysnx:
    incl %ecx
    jmp .LcountSubarraysl
.LcountSubarraysld:
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

