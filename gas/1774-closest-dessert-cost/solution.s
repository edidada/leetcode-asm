# LeetCode 1774. Closest Dessert Cost
# int closestCost(int *baseCosts, int baseCostsSize,
#                 int *toppingCosts, int toppingCostsSize, int target)
# 对每个 base 做 DFS，遍历每个配料的 0 / 1 / 2 份，维护最接近 target 的成本；
# 距离相同时选择更小的成本。
#
# System V AMD64 ABI: rdi = baseCosts, esi = baseCostsSize,
#                     rdx = toppingCosts, ecx = toppingCostsSize,
#                     r8d = target

    .text
    .globl  closestCost
    .type   closestCost, @function
closestCost:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12              # baseCosts
    movl    %esi, %r13d             # baseCostsSize
    movq    %rdx, dessert_toppings(%rip)
    movl    %ecx, dessert_n(%rip)
    movl    %r8d, dessert_target(%rip)
    movl    $0x3fffffff, dessert_best(%rip)
    xorl    %ebx, %ebx

.Lcc_base_loop:
    cmpl    %r13d, %ebx
    jge     .Lcc_done
    movl    (%r12,%rbx,4), %edi
    xorl    %esi, %esi
    call    .Ldessert_dfs
    incl    %ebx
    jmp     .Lcc_base_loop

.Lcc_done:
    movl    dessert_best(%rip), %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   closestCost, .-closestCost

# void dessert_dfs(int cost, int idx)
# edi = 当前成本, esi = 配料下标
.Ldessert_dfs:
    pushq   %rbp
    movq    %rsp, %rbp
    cmpl    dessert_n(%rip), %esi
    je      .Ldfs_leaf

    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movl    %edi, %ebx              # cost
    movl    %esi, %r12d             # idx
    movq    dessert_toppings(%rip), %r13
    movslq  (%r13,%r12,4), %r14     # topping cost

    # 0 份
    movl    %ebx, %edi
    movl    %r12d, %esi
    incl    %esi
    call    .Ldessert_dfs

    # 1 份
    movl    %ebx, %edi
    addl    %r14d, %edi
    movl    %r12d, %esi
    incl    %esi
    call    .Ldessert_dfs

    # 2 份
    movl    %r14d, %edi
    addl    %edi, %edi
    addl    %ebx, %edi
    movl    %r12d, %esi
    incl    %esi
    call    .Ldessert_dfs

    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    leave
    ret

.Ldfs_leaf:
    movl    %edi, %eax
    subl    dessert_target(%rip), %eax
    movl    %eax, %ecx
    sarl    $31, %ecx
    xorl    %ecx, %eax
    subl    %ecx, %eax              # |cost - target|

    movl    dessert_best(%rip), %edx
    movl    %edx, %ecx
    subl    dessert_target(%rip), %ecx
    movl    %ecx, %esi
    sarl    $31, %esi
    xorl    %esi, %ecx
    subl    %esi, %ecx              # |best - target|

    cmpl    %ecx, %eax
    jl      .Ldfs_update
    jg      .Ldfs_leaf_ret
    cmpl    %edx, %edi              # 距离相同取更小成本
    jge     .Ldfs_leaf_ret
.Ldfs_update:
    movl    %edi, dessert_best(%rip)
.Ldfs_leaf_ret:
    leave
    ret

    .bss
    .align  4
dessert_n:
    .zero   4
dessert_target:
    .zero   4
dessert_best:
    .zero   4
    .align  8
dessert_toppings:
    .zero   8

    .section .note.GNU-stack,"",@progbits