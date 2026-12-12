# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3940. Limit Occurrences in Sorted Array
    # int *limitOccurrences(int *nums, int numsSize, int k, int *returnSize)
    # 数组已排序：顺序扫描，每个值最多写入 k 个。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize
    .bss
    .balign 8
lo_out:
    .zero 100005 * 4
    .text
    .globl limitOccurrences
limitOccurrences:
    pushq %rbx
    movq %rcx, %rbx  # returnSize
    leaq lo_out(%rip), %r8
    xorl %r9d, %r9d  # 输出个数
    xorl %r10d, %r10d  # 当前值已保留个数
    xorl %ecx, %ecx
.LlimitOccurrencesloop:
    cmpl %esi, %ecx
    jge .LlimitOccurrencesdone
    movl (%rdi,%rcx,4), %eax
    testl %ecx, %ecx
    jz .LlimitOccurrencesfirst
    movl -4(%rdi,%rcx,4), %r11d
    cmpl %r11d, %eax
    je .LlimitOccurrencessame
.LlimitOccurrencesfirst:
    xorl %r10d, %r10d
.LlimitOccurrencessame:
    cmpl %edx, %r10d
    jge .LlimitOccurrencesskip
    movslq %r9d, %r11
    movl %eax, (%r8,%r11,4)
    incl %r9d
    incl %r10d
.LlimitOccurrencesskip:
    incl %ecx
    jmp .LlimitOccurrencesloop
.LlimitOccurrencesdone:
    movl %r9d, (%rbx)
    movq %r8, %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

