# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 918. Maximum Sum Circular Subarray
    # int maxSubarraySumCircular(int* nums, int numsSize)
    #
    # 环形最大子段和 = max(普通最大子段和, 总和 - 最小子段和)。
    # 全为负数时只能取普通最大子段和。
    .text
    .globl maxSubarraySumCircular
maxSubarraySumCircular:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movl %esi, %r12d
    # kadane 最大
    movl (%rbx), %r8d  # curMax
    movl %r8d, %r9d  # bestMax
    # kadane 最小
    movl %r8d, %r10d  # curMin
    movl %r8d, %r11d  # bestMin
    movl %r8d, %eax  # total
    movl $1, %ecx
.LmaxSubarraySumCircularloop:
    cmpl %r12d, %ecx
    jge .LmaxSubarraySumCircularend
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %edx
    addl %edx, %eax
    # curMax = max(v, curMax+v)
    addl %edx, %r8d
    cmpl %edx, %r8d
    jle .LmaxSubarraySumCircularsetmax
    jmp .LmaxSubarraySumCircularmaxdone
.LmaxSubarraySumCircularsetmax:
    movl %edx, %r8d
.LmaxSubarraySumCircularmaxdone:
    cmpl %r9d, %r8d
    jle .LmaxSubarraySumCircularmaxok
    movl %r8d, %r9d
.LmaxSubarraySumCircularmaxok:
    # curMin = min(v, curMin+v)
    addl %edx, %r10d
    cmpl %edx, %r10d
    jge .LmaxSubarraySumCircularsetmin
    jmp .LmaxSubarraySumCircularmindone
.LmaxSubarraySumCircularsetmin:
    movl %edx, %r10d
.LmaxSubarraySumCircularmindone:
    cmpl %r11d, %r10d
    jge .LmaxSubarraySumCircularminok
    movl %r10d, %r11d
.LmaxSubarraySumCircularminok:
    incl %ecx
    jmp .LmaxSubarraySumCircularloop
.LmaxSubarraySumCircularend:
    # 若 bestMax <= 0，说明全为非正数
    testl %r9d, %r9d
    jg .LmaxSubarraySumCircularcirc
    movl %r9d, %eax
    jmp .LmaxSubarraySumCircularret
.LmaxSubarraySumCircularcirc:
    movl %eax, %edx
    subl %r11d, %edx  # total - bestMin
    cmpl %r9d, %edx
    jle .LmaxSubarraySumCircularretmax
    movl %edx, %r9d
.LmaxSubarraySumCircularretmax:
    movl %r9d, %eax
.LmaxSubarraySumCircularret:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

