# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3551. Minimum Swaps to Sort by Digit Sum
    # int minSwaps(int *nums, int numsSize)
    # 目标是按 (数位和, 数值) 升序排列。先预计算数位和，再用归并排序得到排序后
    # 每个位置应放的原下标，最后把该排列分解为循环，答案 = sum(循环长度 - 1)。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 4
ms_dsarr:
    .zero 100005 * 4
ms_idx:
    .zero 100005 * 4
ms_tmp:
    .zero 100005 * 4
    .balign 1
ms_vis:
    .zero 100005 * 1
    .text
    .globl minSwaps
minSwaps:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    leaq ms_dsarr(%rip), %r14
    leaq ms_idx(%rip), %rbx
    leaq ms_tmp(%rip), %rbp
    # 预计算每个数的数位和
    xorl %ecx, %ecx
.LminSwapsds_loop:
    cmpl %r13d, %ecx
    jge .LminSwapsds_done
    movslq %ecx, %rax
    movl (%r12,%rax,4), %eax
    xorl %r11d, %r11d
.LminSwapsds_inner:
    testl %eax, %eax
    jz .LminSwapsds_store
    xorl %edx, %edx
    movl $10, %r10d
    divl %r10d
    addl %edx, %r11d
    jmp .LminSwapsds_inner
.LminSwapsds_store:
    movl %r11d, (%r14,%rcx,4)
    incl %ecx
    jmp .LminSwapsds_loop
.LminSwapsds_done:
    # idx[i] = i
    xorl %ecx, %ecx
.LminSwapsidx_init:
    cmpl %r13d, %ecx
    jge .LminSwapssort
    movl %ecx, (%rbx,%rcx,4)
    incl %ecx
    jmp .LminSwapsidx_init
    # 自底向上归并排序，比较 (数位和, 数值)
.LminSwapssort:
    movl $1, (%rsp)  # width
.LminSwapssg_outer:
    movl (%rsp), %r8d
    cmpl %r13d, %r8d
    jge .LminSwapssorted
    xorl %r9d, %r9d  # left
.LminSwapssg_seg:
    movl (%rsp), %r8d
    cmpl %r13d, %r9d
    jge .LminSwapssg_pass
    leal (%r9d,%r8d,1), %r10d  # mid
    cmpl %r13d, %r10d
    jle .LminSwapssg_mid
    movl %r13d, %r10d
.LminSwapssg_mid:
    movl %r10d, 8(%rsp)
    leal (%r10d,%r8d,1), %r11d  # right
    cmpl %r13d, %r11d
    jle .LminSwapssg_right
    movl %r13d, %r11d
.LminSwapssg_right:
    movl %r11d, 16(%rsp)
    movl %r9d, %esi  # i
    movl 8(%rsp), %edi  # j
    movl %r9d, %r15d  # k
.LminSwapssg_merge:
    cmpl 8(%rsp), %esi
    jge .LminSwapssg_copy_j
    cmpl 16(%rsp), %edi
    jge .LminSwapssg_copy_i
    movl (%rbx,%rsi,4), %eax
    movl (%rbx,%rdi,4), %ecx
    movl (%r14,%rax,4), %r8d
    movl (%r14,%rcx,4), %r9d
    cmpl %r9d, %r8d
    jl .LminSwapssg_take_i
    jg .LminSwapssg_take_j
    movl (%r12,%rax,4), %r10d
    movl (%r12,%rcx,4), %r11d
    cmpl %r11d, %r10d
    jl .LminSwapssg_take_i
    jg .LminSwapssg_take_j
    cmpl %ecx, %eax
    jl .LminSwapssg_take_i
.LminSwapssg_take_j:
    movl %ecx, (%rbp,%r15,4)
    incl %edi
    jmp .LminSwapssg_next
.LminSwapssg_take_i:
    movl %eax, (%rbp,%r15,4)
    incl %esi
.LminSwapssg_next:
    incl %r15d
    jmp .LminSwapssg_merge
.LminSwapssg_copy_i:
    cmpl 8(%rsp), %esi
    jge .LminSwapssg_done
    movl (%rbx,%rsi,4), %eax
    movl %eax, (%rbp,%r15,4)
    incl %esi
    incl %r15d
    jmp .LminSwapssg_copy_i
.LminSwapssg_copy_j:
    cmpl 16(%rsp), %edi
    jge .LminSwapssg_done
    movl (%rbx,%rdi,4), %eax
    movl %eax, (%rbp,%r15,4)
    incl %edi
    incl %r15d
    jmp .LminSwapssg_copy_j
.LminSwapssg_done:
    movl 16(%rsp), %r9d
    jmp .LminSwapssg_seg
.LminSwapssg_pass:
    xorl %ecx, %ecx
.LminSwapssg_cp:
    cmpl %r13d, %ecx
    jge .LminSwapssg_cpd
    movl (%rbp,%rcx,4), %eax
    movl %eax, (%rbx,%rcx,4)
    incl %ecx
    jmp .LminSwapssg_cp
.LminSwapssg_cpd:
    movl (%rsp), %eax
    shll $1, %eax
    movl %eax, (%rsp)
    jmp .LminSwapssg_outer
.LminSwapssorted:
    # 统计排列的循环数
    leaq ms_vis(%rip), %r8
    xorl %ecx, %ecx
.LminSwapsvis_clr:
    cmpl %r13d, %ecx
    jge .LminSwapscyc_init
    movb $0, (%r8,%rcx,1)
    incl %ecx
    jmp .LminSwapsvis_clr
.LminSwapscyc_init:
    xorl %edi, %edi  # 答案
    xorl %ecx, %ecx
.LminSwapscyc_outer:
    cmpl %r13d, %ecx
    jge .LminSwapsdone
    cmpb $0, (%r8,%rcx,1)
    jne .LminSwapscyc_next
    movl %ecx, %esi
    xorl %edx, %edx  # 循环长度
.LminSwapscyc_walk:
    cmpb $0, (%r8,%rsi,1)
    jne .LminSwapscyc_end
    movb $1, (%r8,%rsi,1)
    movslq %esi, %rax
    movl (%rbx,%rax,4), %esi
    incl %edx
    jmp .LminSwapscyc_walk
.LminSwapscyc_end:
    decl %edx
    addl %edx, %edi
.LminSwapscyc_next:
    incl %ecx
    jmp .LminSwapscyc_outer
.LminSwapsdone:
    movl %edi, %eax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

