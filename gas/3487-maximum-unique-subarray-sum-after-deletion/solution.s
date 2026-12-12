# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3487. Maximum Unique Subarray Sum After Deletion
    # int maxSum(int *nums, int numsSize)
    # 删除任意元素后，可保留所有正数并去重，和最大；若没有正数则保留最大元素。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 1
mu_seen:
    .zero 201 * 1
    .text
    .globl maxSum
maxSum:
    leaq mu_seen(%rip), %r8
    xorl %ecx, %ecx
.LmaxSumclear_seen:
    cmpl $201, %ecx
    jge .LmaxSumclear_done
    movb $0, (%r8,%rcx,1)
    incl %ecx
    jmp .LmaxSumclear_seen
.LmaxSumclear_done:
    movl $2147483648, %eax  # max = INT_MIN
    xorl %edx, %edx  # sum = 0
    xorl %ecx, %ecx
.LmaxSumloop:
    cmpl %esi, %ecx
    jge .LmaxSumdone
    movslq %ecx, %r9
    movl (%rdi,%r9,4), %r10d
    cmpl %eax, %r10d
    jle .LmaxSumno_max
    movl %r10d, %eax
.LmaxSumno_max:
    testl %r10d, %r10d
    jle .LmaxSumnext
    cmpl $100, %r10d
    jg .LmaxSumnext
    cmpb $0, (%r8,%r10,1)
    jne .LmaxSumnext
    movb $1, (%r8,%r10,1)
    addl %r10d, %edx
.LmaxSumnext:
    incl %ecx
    jmp .LmaxSumloop
.LmaxSumdone:
    testl %edx, %edx
    jg .LmaxSumret_sum
    ret  # eax = 最大元素
.LmaxSumret_sum:
    movl %edx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

