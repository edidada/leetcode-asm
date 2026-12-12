# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3587. Minimum Adjacent Swaps to Alternate Parity
    # int minSwaps(int *nums, int numsSize)
    # 相邻交换的最小次数等于把目标奇偶序列与当前序列对齐后各元素位移之和。
    # 记录偶数和奇数出现的下标。若两类数量差超过 1 则无解；否则尝试让偶数
    # 放在偶数位或奇数位（数量相等时两种都试），取较小值。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .equ SW_MAX, 100005
    .bss
    .balign 4
sw_even:
    .zero 100005 * 4
sw_odd:
    .zero 100005 * 4
    .text
    # long long sw_calc(int *pos, int len)
    # 把 pos 中第 i 个元素移到下标 2i 的位移总和。
sw_calc:
    xorl %eax, %eax
    xorl %ecx, %ecx
.Lsw_calcloop:
    cmpl %esi, %ecx
    jge .Lsw_calcdone
    movl (%rdi,%rcx,4), %edx
    movl %ecx, %r8d
    addl %r8d, %r8d
    subl %r8d, %edx
    movl %edx, %r9d
    sarl $31, %r9d
    xorl %r9d, %edx
    subl %r9d, %edx
    movslq %edx, %rdx
    addq %rdx, %rax
    incl %ecx
    jmp .Lsw_calcloop
.Lsw_calcdone:
    ret
    .globl minSwaps
minSwaps:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    leaq sw_even(%rip), %r14
    leaq sw_odd(%rip), %r15
    xorl %r8d, %r8d  # 偶数个数
    xorl %r9d, %r9d  # 奇数个数
    xorl %ecx, %ecx
.LminSwapsscan:
    cmpl %r13d, %ecx
    jge .LminSwapsscan_done
    movl (%r12,%rcx,4), %eax
    testb $1, %al
    jnz .LminSwapsodd
    movl %ecx, (%r14,%r8,4)
    incl %r8d
    jmp .LminSwapsnext
.LminSwapsodd:
    movl %ecx, (%r15,%r9,4)
    incl %r9d
.LminSwapsnext:
    incl %ecx
    jmp .LminSwapsscan
.LminSwapsscan_done:
    movl %r8d, %eax
    subl %r9d, %eax
    movl %eax, %edx
    sarl $31, %edx
    xorl %edx, %eax
    subl %edx, %eax  # |偶数个数 - 奇数个数|
    cmpl $1, %eax
    jg .LminSwapsimpossible
    movl %r8d, %ebx  # 偶数个数
    movl %r9d, %r12d  # 奇数个数
    cmpl %r12d, %ebx
    jg .LminSwapsevens_more
    jl .LminSwapsodds_more
    movq %r14, %rdi
    movl %ebx, %esi
    call sw_calc
    movq %rax, %r13
    movq %r15, %rdi
    movl %r12d, %esi
    call sw_calc
    cmpq %r13, %rax
    jle .LminSwapsret
    movq %r13, %rax
    jmp .LminSwapsret
.LminSwapsevens_more:
    movq %r14, %rdi
    movl %ebx, %esi
    call sw_calc
    jmp .LminSwapsret
.LminSwapsodds_more:
    movq %r15, %rdi
    movl %r12d, %esi
    call sw_calc
    jmp .LminSwapsret
.LminSwapsimpossible:
    movl $-1, %eax
    jmp .LminSwapsret2
.LminSwapsret:
    # rax 已经是答案
.LminSwapsret2:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

