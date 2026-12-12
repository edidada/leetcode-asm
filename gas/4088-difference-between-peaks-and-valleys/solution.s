# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4088. Difference Between Peaks and Valleys
    # int peakValleyDifference(int *nums, int numsSize)
    # 跳过首尾，中间元素同时大于两侧记为峰、同时小于两侧记为谷，最后做差。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl peakValleyDifference
peakValleyDifference:
    xorl %r8d, %r8d  # 峰和
    xorl %r9d, %r9d  # 谷和
    movl $1, %ecx
.LpeakValleyDifferenceloop:
    movl %esi, %eax
    decl %eax
    cmpl %eax, %ecx
    jge .LpeakValleyDifferencedone
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %eax
    movl -4(%rdi,%rdx,4), %r10d
    movl 4(%rdi,%rdx,4), %r11d
    cmpl %r10d, %eax
    jle .LpeakValleyDifferencecheckvalley
    cmpl %r11d, %eax
    jle .LpeakValleyDifferencenext
    addl %eax, %r8d
    jmp .LpeakValleyDifferencenext
.LpeakValleyDifferencecheckvalley:
    cmpl %r10d, %eax
    jge .LpeakValleyDifferencenext
    cmpl %r11d, %eax
    jge .LpeakValleyDifferencenext
    addl %eax, %r9d
.LpeakValleyDifferencenext:
    incl %ecx
    jmp .LpeakValleyDifferenceloop
.LpeakValleyDifferencedone:
    movl %r8d, %eax
    subl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

