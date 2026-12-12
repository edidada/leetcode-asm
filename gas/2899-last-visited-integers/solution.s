# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2899. Last Visited Integers
    # int* lastVisitedIntegers(int* nums, int numsSize, int* returnSize)
    #
    .bss
    .balign 4
st9c:
    .zero 100005 * 4
rs9c:
    .zero 100005 * 4
    .text
    .globl lastVisitedIntegers
lastVisitedIntegers:
    pushq %rbx
    movq %rdx, %rbx  # returnSize
    leaq st9c(%rip), %r8
    leaq rs9c(%rip), %r9
    xorl %r10d, %r10d  # 栈深
    xorl %r11d, %r11d  # 答案个数
    xorl %eax, %eax  # 连续 -1 计数
    xorl %ecx, %ecx
.LlastVisitedIntegersl:
    cmpl %esi, %ecx
    jge .LlastVisitedIntegersld
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %edx
    testl %edx, %edx
    js .LlastVisitedIntegersneg
    movl %edx, (%r8,%r10,4)
    incl %r10d
    xorl %eax, %eax
    jmp .LlastVisitedIntegersnx
.LlastVisitedIntegersneg:
    incl %eax
    movl $-1, %edx
    cmpl %r10d, %eax
    jg .LlastVisitedIntegerspush
    movl %r10d, %edx
    subl %eax, %edx
    movslq %edx, %rdx
    movl (%r8,%rdx,4), %edx
.LlastVisitedIntegerspush:
    movl %edx, (%r9,%r11,4)
    incl %r11d
.LlastVisitedIntegersnx:
    incl %ecx
    jmp .LlastVisitedIntegersl
.LlastVisitedIntegersld:
    movl %r11d, (%rbx)
    leaq rs9c(%rip), %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

