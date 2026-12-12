# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1567. Maximum Length of Subarray With Positive Product
    # int getMaxLen(int* nums, int numsSize)
    #
    # 记录以当前位置结尾、乘积为正/负的最长长度。
    .text
    .globl getMaxLen
getMaxLen:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r8d, %r8d  # 正长度
    xorl %r9d, %r9d  # 负长度
    xorl %r10d, %r10d  # 答案
    xorl %ecx, %ecx
.LgetMaxLenl:
    cmpl %r12d, %ecx
    jge .LgetMaxLendn
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    testl %edx, %edx
    jz .LgetMaxLenzero
    js .LgetMaxLenneg
    # 正数
    incl %r8d
    testl %r9d, %r9d
    jz .LgetMaxLenposn
    incl %r9d
.LgetMaxLenposn:
    jmp .LgetMaxLenupd
.LgetMaxLenneg:
    # 负数：交换角色
    movl %r8d, %eax
    testl %r9d, %r9d
    jz .LgetMaxLennegn
    leal 1(%r9d), %r8d
    jmp .LgetMaxLennegn2
.LgetMaxLennegn:
    xorl %r8d, %r8d
.LgetMaxLennegn2:
    incl %eax
    movl %eax, %r9d  # 新负长度 = 旧正长度 + 1
    jmp .LgetMaxLenupd
.LgetMaxLenzero:
    xorl %r8d, %r8d
    xorl %r9d, %r9d
.LgetMaxLenupd:
    cmpl %r10d, %r8d
    jle .LgetMaxLennx
    movl %r8d, %r10d
.LgetMaxLennx:
    incl %ecx
    jmp .LgetMaxLenl
.LgetMaxLendn:
    movl %r10d, %eax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

