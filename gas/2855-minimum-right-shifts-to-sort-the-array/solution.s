# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2855. Minimum Right Shifts to Sort the Array
    # int minimumRightShifts(int* nums, int numsSize)
    #
    # 右移能排好序的要求：数组是「循环有序」的，即恰有一个下降点。
    .text
    .globl minimumRightShifts
minimumRightShifts:
    xorl %r8d, %r8d  # 下降点个数
    xorl %r9d, %r9d  # 下降点下标
    movl $0, %ecx
.LminimumRightShiftsl:
    movl %ecx, %eax
    incl %eax
    cmpl %esi, %eax
    jge .LminimumRightShiftsld
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    cmpl 4(%rdi,%rax,4), %edx
    jle .LminimumRightShiftsnx
    incl %r8d
    movl %ecx, %r9d
.LminimumRightShiftsnx:
    incl %ecx
    jmp .LminimumRightShiftsl
.LminimumRightShiftsld:
    cmpl $0, %r8d
    je .LminimumRightShiftszero
    cmpl $1, %r8d
    jne .LminimumRightShiftsbad
    # 还需要首元素大于末元素，才可能靠右移排好序
    movl (%rdi), %eax
    movslq %esi, %rdx
    cmpl -4(%rdi,%rdx,4), %eax
    jle .LminimumRightShiftsbad
    movl %esi, %eax
    decl %eax
    subl %r9d, %eax
    ret
.LminimumRightShiftszero:
    xorl %eax, %eax
    ret
.LminimumRightShiftsbad:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

