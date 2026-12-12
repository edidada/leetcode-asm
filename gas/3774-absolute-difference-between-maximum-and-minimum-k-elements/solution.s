# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3774. Absolute Difference Between Maximum and Minimum K Elements
    # int absDifference(int *nums, int numsSize, int k)
    # 复制后升序排序，前 k 个之和是最小 k 元素之和，后 k 个之和是最大 k 元素之和，取绝对差。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
ad_buf:
    .zero 128 * 4
    .text
    .globl absDifference
absDifference:
    leaq ad_buf(%rip), %r8
    xorl %ecx, %ecx
.LabsDifferencecopy:
    cmpl %esi, %ecx
    jge .LabsDifferencesort_setup
    movl (%rdi,%rcx,4), %eax
    movl %eax, (%r8,%rcx,4)
    incl %ecx
    jmp .LabsDifferencecopy
.LabsDifferencesort_setup:
    movl $1, %ecx
.LabsDifferenceouter:
    cmpl %esi, %ecx
    jge .LabsDifferencesums
    movl (%r8,%rcx,4), %r9d
    movl %ecx, %r10d
    decl %r10d
.LabsDifferenceinner:
    cmpl $0, %r10d
    jl .LabsDifferenceplace
    movl (%r8,%r10,4), %eax
    cmpl %r9d, %eax
    jle .LabsDifferenceplace
    movl %eax, 4(%r8,%r10,4)
    decl %r10d
    jmp .LabsDifferenceinner
.LabsDifferenceplace:
    incl %r10d
    movl %r9d, (%r8,%r10,4)
    incl %ecx
    jmp .LabsDifferenceouter
.LabsDifferencesums:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LabsDifferencelow:
    cmpl %edx, %ecx
    jge .LabsDifferencehigh_setup
    addl (%r8,%rcx,4), %eax
    incl %ecx
    jmp .LabsDifferencelow
.LabsDifferencehigh_setup:
    xorl %r9d, %r9d
    movl %esi, %ecx
    subl %edx, %ecx
.LabsDifferencehigh:
    cmpl %esi, %ecx
    jge .LabsDifferencedone
    addl (%r8,%rcx,4), %r9d
    incl %ecx
    jmp .LabsDifferencehigh
.LabsDifferencedone:
    subl %eax, %r9d
    movl %r9d, %eax
    jge .LabsDifferenceret
    negl %eax
.LabsDifferenceret:
    ret
    .section .note.GNU-stack,"",@progbits

