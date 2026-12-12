# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2771. Longest Non-decreasing Subarray From Two Arrays
    # int maxNonDecreasingLength(int* nums1, int nums1Size, int* nums2, int* nums2Size)
    # 实际签名：int maxNonDecreasingLength(int* nums1, int nums1Size, int* nums2, int nums2Size)
    .bss
l1_2771:
    .zero 1 * 4
l2_2771:
    .zero 1 * 4
n1_2771:
    .zero 1 * 4
n2_2771:
    .zero 1 * 4
best2771:
    .zero 1 * 4
    .text
    .globl maxNonDecreasingLength
maxNonDecreasingLength:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %rbx
    movq %rdx, %r12
    movl %esi, %r13d
    movl $1, l1_2771(%rip)
    movl $1, l2_2771(%rip)
    movl $1, best2771(%rip)
    movl $1, %ecx
.LmaxNonDecreasingLengthl:
    cmpl %r13d, %ecx
    jge .LmaxNonDecreasingLengthld
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r8d  # a
    movl (%r12,%rdx,4), %r9d  # b
    movl -4(%rbx,%rdx,4), %r10d  # p1
    movl -4(%r12,%rdx,4), %r11d  # p2
    # n1
    movl $1, %eax
    cmpl %r10d, %r8d
    jl .LmaxNonDecreasingLengtha1
    movl l1_2771(%rip), %esi
    incl %esi
    movl %esi, %eax
.LmaxNonDecreasingLengtha1:
    movl $1, %edi
    cmpl %r11d, %r8d
    jl .LmaxNonDecreasingLengtha2
    movl l2_2771(%rip), %esi
    incl %esi
    movl %esi, %edi
.LmaxNonDecreasingLengtha2:
    cmpl %eax, %edi
    jle .LmaxNonDecreasingLengtha3
    movl %edi, %eax
.LmaxNonDecreasingLengtha3:
    movl %eax, n1_2771(%rip)
    # n2
    movl $1, %eax
    cmpl %r10d, %r9d
    jl .LmaxNonDecreasingLengthb1
    movl l1_2771(%rip), %esi
    incl %esi
    movl %esi, %eax
.LmaxNonDecreasingLengthb1:
    movl $1, %edi
    cmpl %r11d, %r9d
    jl .LmaxNonDecreasingLengthb2
    movl l2_2771(%rip), %esi
    incl %esi
    movl %esi, %edi
.LmaxNonDecreasingLengthb2:
    cmpl %eax, %edi
    jle .LmaxNonDecreasingLengthb3
    movl %edi, %eax
.LmaxNonDecreasingLengthb3:
    movl %eax, n2_2771(%rip)
    # 更新状态
    movl n1_2771(%rip), %esi
    movl %esi, l1_2771(%rip)
    movl n2_2771(%rip), %edi
    movl %edi, l2_2771(%rip)
    cmpl %edi, %esi
    jge .LmaxNonDecreasingLengthb4
    movl %edi, %esi
.LmaxNonDecreasingLengthb4:
    cmpl best2771(%rip), %esi
    jle .LmaxNonDecreasingLengthb5
    movl %esi, best2771(%rip)
.LmaxNonDecreasingLengthb5:
    incl %ecx
    jmp .LmaxNonDecreasingLengthl
.LmaxNonDecreasingLengthld:
    movl best2771(%rip), %eax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

