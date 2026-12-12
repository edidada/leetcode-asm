# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3978. Unique Middle Element
    # bool isMiddleElementUnique(int *nums, int numsSize)
    # 取中间元素，再数它出现几次，恰为 1 才返回 true。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl isMiddleElementUnique
isMiddleElementUnique:
    movl %esi, %eax
    shrl $1, %eax
    movslq %eax, %rax
    movl (%rdi,%rax,4), %r8d  # 中间值
    xorl %r9d, %r9d  # 计数
    xorl %ecx, %ecx
.LisMiddleElementUniqueloop:
    cmpl %esi, %ecx
    jge .LisMiddleElementUniquedone
    movslq %ecx, %rax
    cmpl (%rdi,%rax,4), %r8d
    jne .LisMiddleElementUniquenext
    incl %r9d
.LisMiddleElementUniquenext:
    incl %ecx
    jmp .LisMiddleElementUniqueloop
.LisMiddleElementUniquedone:
    xorl %eax, %eax
    cmpl $1, %r9d
    sete %al
    ret
    .section .note.GNU-stack,"",@progbits

