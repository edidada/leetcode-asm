# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3379. Transformed Array
    # int *constructTransformedArray(int *nums, int numsSize, int *returnSize)
    # result[i] = nums[((i + nums[i]) % n + n) % n]，用静态数组返回。
    #
    # System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize
    .bss
    .balign 4
ta_res:
    .zero 1000 * 4
    .text
    .globl constructTransformedArray
constructTransformedArray:
    movq %rdi, %r11  # nums
    leaq ta_res(%rip), %r8
    # 清空结果缓冲区
    movq %r8, %rdi
    xorl %eax, %eax
    movl %esi, %ecx
    rep stosl
    movq %r11, %rdi
    movl %esi, (%rdx)  # *returnSize = n
    xorl %r10d, %r10d  # i
.LconstructTransformedArrayloop:
    cmpl %esi, %r10d
    jge .LconstructTransformedArraydone
    movl (%rdi,%r10,4), %ecx  # x = nums[i]
    leal (%r10,%rcx,1), %r9d  # s = i + x
    movl %r9d, %eax
    cdq 
    idivl %esi  # edx = s % n
    movl %edx, %eax
    addl %esi, %eax
    cmpl %esi, %eax
    jl .LconstructTransformedArraymod_ok
    subl %esi, %eax
.LconstructTransformedArraymod_ok:
    movl (%rdi,%rax,4), %ecx
    movl %ecx, (%r8,%r10,4)
    incl %r10d
    jmp .LconstructTransformedArrayloop
.LconstructTransformedArraydone:
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

