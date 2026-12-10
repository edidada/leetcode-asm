# LeetCode 1711. Count Good Meals
# int countPairsMeals(int *deliciousness, int deliciousnessSize)
# 两数之和必须是 2 的幂。枚举不超过 2^21 的每个 2 的幂，
# 用计数数组查询能和当前值配对的已出现元素个数。
#
# System V AMD64 ABI: rdi = deliciousness, esi = size, 返回值 eax

    .text
    .globl  countPairsMeals
    .type   countPairsMeals, @function
countPairsMeals:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12              # deliciousness
    movl    %esi, %r13d             # size
    leaq    meal_counts(%rip), %r8

    # 清空计数数组
    xorl    %eax, %eax
    movq    %r8, %rdi
    movl    $1048577, %ecx
    cld
    rep stosl

    xorl    %r14d, %r14d            # 答案
    xorl    %ebx, %ebx              # i

.Lcm_outer:
    cmpl    %r13d, %ebx
    jge     .Lcm_done

    movl    (%r12,%rbx,4), %r10d    # v
    movl    $1, %r9d                # power = 1

.Lcm_power:
    cmpl    $2097152, %r9d          # 2^21
    jg      .Lcm_after_power
    movl    %r9d, %eax
    subl    %r10d, %eax             # 需要的配对值
    js      .Lcm_next_power
    cmpl    $1048576, %eax          # 超过最大可能值则不可能出现
    jg      .Lcm_next_power
    movl    (%r8,%rax,4), %ecx
    addq    %rcx, %r14

.Lcm_next_power:
    shll    $1, %r9d
    jmp     .Lcm_power

.Lcm_after_power:
    incl    (%r8,%r10,4)
    incl    %ebx
    jmp     .Lcm_outer

.Lcm_done:
    movl    %r14d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countPairsMeals, .-countPairsMeals

    .bss
    .align  4
meal_counts:
    .zero   4194308

    .section .note.GNU-stack,"",@progbits