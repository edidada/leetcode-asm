# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3576. Transform Array to All Equal Elements
    # bool canMakeEqual(int *nums, int numsSize, int k)
    # 最终数组只能全为 nums[0] 或 -nums[0]。从左到右贪心：若当前位置在
    # 之前翻转的影响下仍不等于目标，就必须翻转 (i, i+1)，操作数加一。
    # 检查操作数不超过 k 且最后一个元素也等于目标。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .text
    # bool cme_check(nums, n, target, k)
    # rdi = nums, esi = n, edx = target, ecx = k
cme_check:
    xorl %eax, %eax  # 操作数
    movl $1, %r8d  # 当前翻转符号
    xorl %r9d, %r9d  # i
.Lcme_checkloop:
    leal 1(%r9), %r10d
    cmpl %esi, %r10d
    jge .Lcme_checklast
    movl (%rdi,%r9,4), %r10d
    imull %r8d, %r10d
    cmpl %edx, %r10d
    jne .Lcme_checkflip
    movl $1, %r8d
    jmp .Lcme_checknext
.Lcme_checkflip:
    movl $-1, %r8d
    incl %eax
.Lcme_checknext:
    incl %r9d
    jmp .Lcme_checkloop
.Lcme_checklast:
    cmpl %ecx, %eax
    jg .Lcme_checkfalse
    movl (%rdi,%r9,4), %r10d
    imull %r8d, %r10d
    cmpl %edx, %r10d
    jne .Lcme_checkfalse
    movl $1, %eax
    ret
.Lcme_checkfalse:
    xorl %eax, %eax
    ret
    .globl canMakeEqual
canMakeEqual:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %r12
    movl %esi, %ebx
    movl %edx, %r13d
    movq %r12, %rdi
    movl %ebx, %esi
    movl (%r12), %edx
    movl %r13d, %ecx
    call cme_check
    testl %eax, %eax
    jnz .LcanMakeEqualyes
    movq %r12, %rdi
    movl %ebx, %esi
    movl (%r12), %edx
    negl %edx
    movl %r13d, %ecx
    call cme_check
.LcanMakeEqualyes:
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

