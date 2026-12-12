# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3314. Construct the Minimum Bitwise Array I
    # int *minBitwiseArray(int *nums, int numsSize, int *returnSize)
    # 对每个数暴力枚举 x，找到最小的 x 使 x | (x + 1) == nums[i]。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 4
t3314_res:
    .zero 1005 * 4
    .text
    .globl minBitwiseArray
minBitwiseArray:
    movl %esi, (%rdx)  # *returnSize = numsSize
    leaq t3314_res(%rip), %r8
    xorl %ecx, %ecx
.LminBitwiseArrayloop:
    cmpl %esi, %ecx
    jge .LminBitwiseArraydone
    movl (%rdi,%rcx,4), %eax  # v
    xorl %edx, %edx  # x
.LminBitwiseArraytry:
    cmpl %eax, %edx
    jge .LminBitwiseArraynone
    leal 1(%rdx), %r9d
    movl %edx, %r10d
    orl %r9d, %r10d
    cmpl %eax, %r10d
    je .LminBitwiseArrayfound
    incl %edx
    jmp .LminBitwiseArraytry
.LminBitwiseArrayfound:
    movl %edx, (%r8,%rcx,4)
    jmp .LminBitwiseArraynext
.LminBitwiseArraynone:
    movl $-1, (%r8,%rcx,4)
.LminBitwiseArraynext:
    incl %ecx
    jmp .LminBitwiseArrayloop
.LminBitwiseArraydone:
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

