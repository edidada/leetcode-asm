# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3467. Transform Array by Parity
    # int *transformArray(int *nums, int numsSize, int *returnSize)
    # 先写入所有偶数，再写入所有奇数，结果放在静态缓冲区。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 4
transform_array_result:
    .zero 512 * 4
    .text
    .globl transformArray
transformArray:
    leaq transform_array_result(%rip), %r8
    movl %esi, (%rdx)  # *returnSize = numsSize
    xorl %ecx, %ecx  # i = 0
    xorl %r9d, %r9d  # out = 0
.LtransformArrayeven_loop:
    cmpl %esi, %ecx
    jge .LtransformArrayodd_start
    movl (%rdi,%rcx,4), %eax
    testl $1, %eax
    jnz .LtransformArrayeven_next
    movl %eax, (%r8,%r9,4)
    incl %r9d
.LtransformArrayeven_next:
    incl %ecx
    jmp .LtransformArrayeven_loop
.LtransformArrayodd_start:
    xorl %ecx, %ecx
.LtransformArrayodd_loop:
    cmpl %esi, %ecx
    jge .LtransformArraydone
    movl (%rdi,%rcx,4), %eax
    testl $1, %eax
    jz .LtransformArrayodd_next
    movl %eax, (%r8,%r9,4)
    incl %r9d
.LtransformArrayodd_next:
    incl %ecx
    jmp .LtransformArrayodd_loop
.LtransformArraydone:
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

