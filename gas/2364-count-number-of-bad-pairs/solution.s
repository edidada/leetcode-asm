# LeetCode 2364. Count Number of Bad Pairs
# long long countBadPairs(int *nums, int numsSize)
# 好数对满足 nums[j] - nums[i] == j - i，即 nums[i] - i 相同。
# 用开放寻址哈希表统计每个 nums[i] - i 之前出现的次数，
# 好数对数量累加该次数，坏数对 = 总对数 - 好数对。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  countBadPairs
    .type   countBadPairs, @function
countBadPairs:
    pushq   %rbx
    movq    %rdi, %rbx
    leaq    cbp_keys(%rip), %rdi
    xorl    %eax, %eax
    movl    $262144, %ecx
    cld
    rep stosq
    leaq    cbp_cnt(%rip), %rdi
    movl    $262144, %ecx
    rep stosl
    movq    %rbx, %rdi
    leaq    cbp_keys(%rip), %r10
    leaq    cbp_cnt(%rip), %r11
    xorl    %r9d, %r9d              # good pairs count
    xorl    %ecx, %ecx              # index
.Lcbp_loop:
    cmpl    %esi, %ecx
    jge     .Lcbp_done
    movslq  (%rdi,%rcx,4), %r8
    subq    %rcx, %r8               # key = nums[i] - i
    movq    %r8, %rax
    movabsq $0x9E3779B97F4A7C15, %rdx
    imulq   %rdx, %rax
    shrq    $40, %rax
    andl    $262143, %eax
.Lcbp_probe:
    movl    (%r11,%rax,4), %edx
    testl   %edx, %edx
    jz      .Lcbp_empty
    cmpq    %r8, (%r10,%rax,8)
    je      .Lcbp_found
    incl    %eax
    andl    $262143, %eax
    jmp     .Lcbp_probe
.Lcbp_found:
    addq    %rdx, %r9               # good += 之前出现次数
    incl    (%r11,%rax,4)
    jmp     .Lcbp_next
.Lcbp_empty:
    movq    %r8, (%r10,%rax,8)
    movl    $1, (%r11,%rax,4)
.Lcbp_next:
    incl    %ecx
    jmp     .Lcbp_loop
.Lcbp_done:
    movl    %esi, %eax
    movl    %esi, %edx
    decl    %edx
    imulq   %rdx, %rax              # n * (n - 1)
    shrq    $1, %rax
    subq    %r9, %rax               # 总对数 - 好数对
    popq    %rbx
    ret
    .size   countBadPairs, .-countBadPairs

    .bss
    .align  8
cbp_keys:
    .zero   2097152
    .align  4
cbp_cnt:
    .zero   1048576

    .section .note.GNU-stack,"",@progbits