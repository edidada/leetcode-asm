# LeetCode 2597. The Number of Beautiful Subsets
# int beautifulSubsets(int *nums, int numsSize, int k)
# 回溯枚举子集。用计数数组记录当前已选数字，
# 加入 x 前检查 x-k 与 x+k 是否已出现。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
# 参数：rdi = nums, esi = n, edx = k, ecx = index
# 返回：eax = 合法子集数量（包含空集）
.Lbs_dfs:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d
    movl    %ecx, %r15d
    leaq    bs_cnt(%rip), %rbp

    cmpl    %r13d, %r15d
    jge     .Lbs_leaf

    # 不选当前元素
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %r14d, %edx
    leal    1(%r15), %ecx
    call    .Lbs_dfs
    movl    %eax, %ebx

    # 检查能否选择当前元素
    movl    (%r12,%r15,4), %eax
    movl    %eax, %ecx
    subl    %r14d, %ecx
    cmpl    $0, %ecx
    jl      .Lbs_no_low
    cmpl    $0, (%rbp,%rcx,4)
    jne     .Lbs_skip_include
.Lbs_no_low:
    movl    %eax, %ecx
    addl    %r14d, %ecx
    cmpl    $2000, %ecx
    jg      .Lbs_no_high
    cmpl    $0, (%rbp,%rcx,4)
    jne     .Lbs_skip_include
.Lbs_no_high:
    incl    (%rbp,%rax,4)
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %r14d, %edx
    leal    1(%r15), %ecx
    call    .Lbs_dfs
    addl    %eax, %ebx
    movl    (%r12,%r15,4), %eax
    decl    (%rbp,%rax,4)

.Lbs_skip_include:
    movl    %ebx, %eax
    jmp     .Lbs_done
.Lbs_leaf:
    movl    $1, %eax
.Lbs_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .globl  beautifulSubsets
    .type   beautifulSubsets, @function
beautifulSubsets:
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d

    leaq    bs_cnt(%rip), %rdi
    xorl    %eax, %eax
    movl    $2001, %ecx
    cld
    rep stosl

    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %r14d, %edx
    xorl    %ecx, %ecx
    call    .Lbs_dfs
    decl    %eax                    # 去掉空集

    popq    %r14
    popq    %r13
    popq    %r12
    ret
    .size   beautifulSubsets, .-beautifulSubsets

    .bss
    .align  4
bs_cnt:
    .zero   8004

    .section .note.GNU-stack,"",@progbits