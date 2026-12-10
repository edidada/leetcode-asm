# LeetCode 1620. Coordinate with Maximum Network Quality
# int *bestCoordinate(int **towers, int towersSize, int *towersColSize,
#                     int *returnSize)
# 坐标范围只有 0..50，直接枚举每个整数坐标并计算信号质量。
# 质量 = sum(floor(qi / (1 + distance)))
# 为避免浮点误差，用整数判定 floor 值：m 满足 m*m*d <= (q-m)^2。
#
# System V AMD64 ABI: rdi = towers, esi = towersSize,
#                     rdx = towersColSize, rcx = returnSize

    .text
    .globl  bestCoordinate
    .type   bestCoordinate, @function
bestCoordinate:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # towers
    movl    %esi, %r13d             # towersSize
    movq    %rcx, %r14              # returnSize
    movl    $-1, (%rsp)             # maxQuality
    xorl    %r15d, %r15d            # bestX
    xorl    %ebx, %ebx              # bestY

    xorl    %r8d, %r8d              # x = 0
.Lbc_xloop:
    cmpl    $50, %r8d
    jg      .Lbc_xdone
    xorl    %r9d, %r9d              # y = 0

.Lbc_yloop:
    cmpl    $50, %r9d
    jg      .Lbc_ynext
    xorl    %r11d, %r11d            # quality
    xorl    %r10d, %r10d            # tower index

.Lbc_tower:
    cmpl    %r13d, %r10d
    jge     .Lbc_tower_done

    movq    (%r12,%r10,8), %rax
    movl    %r8d, %ecx
    subl    (%rax), %ecx
    imull   %ecx, %ecx              # dx^2
    movl    %r9d, %edx
    subl    4(%rax), %edx
    imull   %edx, %edx              # dy^2
    addl    %edx, %ecx              # d

    movl    8(%rax), %edx           # q

    # 求最大的 m 不大于 q，满足 m*(1+sqrt(d)) <= q
    movl    %edx, %eax
.Lbc_mcheck:
    testl   %eax, %eax
    je      .Lbc_mfound
    movl    %edx, %esi
    subl    %eax, %esi              # t = q - m
    movl    %eax, %edi
    imull   %eax, %edi
    imull   %ecx, %edi              # m^2 * d
    imull   %esi, %esi              # t^2
    cmpl    %esi, %edi
    jle     .Lbc_mfound
    decl    %eax
    jmp     .Lbc_mcheck

.Lbc_mfound:
    addl    %eax, %r11d

.Lbc_next_tower:
    incl    %r10d
    jmp     .Lbc_tower

.Lbc_tower_done:
    cmpl    (%rsp), %r11d
    jle     .Lbc_no_update           # 严格大于才能保留较小坐标
    movl    %r11d, (%rsp)
    movl    %r8d, %r15d
    movl    %r9d, %ebx

.Lbc_no_update:
    incl    %r9d
    jmp     .Lbc_yloop

.Lbc_ynext:
    incl    %r8d
    jmp     .Lbc_xloop

.Lbc_xdone:
    movl    $2, (%r14)
    leaq    best_coordinate_result(%rip), %rax
    movl    %r15d, (%rax)
    movl    %ebx, 4(%rax)

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   bestCoordinate, .-bestCoordinate

    .bss
    .align  4
best_coordinate_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits