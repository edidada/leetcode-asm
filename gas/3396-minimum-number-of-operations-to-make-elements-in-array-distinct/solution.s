# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3396. Minimum Number of Operations to Make Elements in Array Distinct
    # int minimumOperationsDistinct(int *nums, int numsSize)
    # 每次删除前 3 个元素。从 0 次开始，检查剩余后缀是否所有元素互不相同。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl minimumOperationsDistinct
minimumOperationsDistinct:
    xorl %r8d, %r8d  # ops
.LminimumOperationsDistinctouter:
    leal (%r8,%r8,2), %r9d  # start = ops * 3
    cmpl %esi, %r9d
    jge .LminimumOperationsDistinctdone  # 后缀为空，视为互不相同
    movl %r9d, %r10d  # i = start
.LminimumOperationsDistincti_loop:
    cmpl %esi, %r10d
    jge .LminimumOperationsDistinctdone
    leal 1(%r10), %r11d  # j = i + 1
.LminimumOperationsDistinctj_loop:
    cmpl %esi, %r11d
    jge .LminimumOperationsDistincti_next
    movl (%rdi,%r10,4), %eax
    cmpl (%rdi,%r11,4), %eax
    je .LminimumOperationsDistinctduplicate
    incl %r11d
    jmp .LminimumOperationsDistinctj_loop
.LminimumOperationsDistincti_next:
    incl %r10d
    jmp .LminimumOperationsDistincti_loop
.LminimumOperationsDistinctduplicate:
    incl %r8d  # 再删除一个三元组
    jmp .LminimumOperationsDistinctouter
.LminimumOperationsDistinctdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

