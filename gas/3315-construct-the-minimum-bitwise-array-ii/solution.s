# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3315. Construct the Minimum Bitwise Array II
    # int *minBitwiseArray(int *nums, int numsSize, int *returnSize)
    # 设 n 末尾连续 1 的个数为 t（n 为奇数时 t >= 1），则最小解为
    #   x = n - 2^(t-1)
    # 偶数（题目中只有 2）无解，返回 -1。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 4
t3315_res:
    .zero 1005 * 4
    .text
    .globl minBitwiseArray
minBitwiseArray:
    movl %esi, (%rdx)  # *returnSize = numsSize
    leaq t3315_res(%rip), %r8
    xorl %r11d, %r11d  # i
.LminBitwiseArrayloop:
    cmpl %esi, %r11d
    jge .LminBitwiseArraydone
    movl (%rdi,%r11,4), %eax
    xorl %r9d, %r9d  # t
.LminBitwiseArraytrail:
    cmpl $31, %r9d
    ja .LminBitwiseArraynone
    btl %r9d, %eax
    jnc .LminBitwiseArraycalc
    incl %r9d
    jmp .LminBitwiseArraytrail
.LminBitwiseArraycalc:
    testl %r9d, %r9d
    jz .LminBitwiseArraynone  # 偶数
    decl %r9d
    movl %r9d, %ecx
    movl $1, %r10d
    shll %cl, %r10d  # 2^(t-1)
    movl %eax, %edx
    subl %r10d, %edx
    movl %edx, (%r8,%r11,4)
    jmp .LminBitwiseArraynext
.LminBitwiseArraynone:
    movl $-1, (%r8,%r11,4)
.LminBitwiseArraynext:
    incl %r11d
    jmp .LminBitwiseArrayloop
.LminBitwiseArraydone:
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

