# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3309. Maximum Possible Number by Binary Concatenation
    # int maxGoodNumber(int *nums, int numsSize)
    # nums 固定 3 个元素，枚举 6 种排列，按顺序拼接二进制表示取最大值。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .section .rodata
    .balign 1
perms3309:
    .byte 0, 1, 2, 0, 0, 0, 0, 0
    .byte 0, 2, 1, 0, 0, 0, 0, 0
    .byte 1, 0, 2, 0, 0, 0, 0, 0
    .byte 1, 2, 0, 0, 0, 0, 0, 0
    .byte 2, 0, 1, 0, 0, 0, 0, 0
    .byte 2, 1, 0, 0, 0, 0, 0, 0
    .text
    .globl maxGoodNumber
maxGoodNumber:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %r13  # nums
    leaq perms3309(%rip), %r12
    xorl %r9d, %r9d  # best
    xorl %r10d, %r10d  # 排列下标
.LmaxGoodNumberperm:
    cmpl $6, %r10d
    jge .LmaxGoodNumberdone
    leaq (%r12,%r10,8), %rdx
    xorl %r11d, %r11d  # 拼接结果
    xorl %r8d, %r8d  # j
.LmaxGoodNumberinner:
    cmpl $3, %r8d
    jge .LmaxGoodNumbernext_perm
    movzbl (%rdx,%r8,1), %eax
    movl (%r13,%rax,4), %ebx
    movl %ebx, %eax
    xorl %ecx, %ecx  # 二进制位数
.LmaxGoodNumberbl:
    testl %eax, %eax
    jz .LmaxGoodNumbershift
    shrl $1, %eax
    incl %ecx
    jmp .LmaxGoodNumberbl
.LmaxGoodNumbershift:
    movl %r11d, %eax
    shll %cl, %eax
    orl %ebx, %eax
    movl %eax, %r11d
    incl %r8d
    jmp .LmaxGoodNumberinner
.LmaxGoodNumbernext_perm:
    cmpl %r9d, %r11d
    jle .LmaxGoodNumbernp
    movl %r11d, %r9d
.LmaxGoodNumbernp:
    incl %r10d
    jmp .LmaxGoodNumberperm
.LmaxGoodNumberdone:
    movl %r9d, %eax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

