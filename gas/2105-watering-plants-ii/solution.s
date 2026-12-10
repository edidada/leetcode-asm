# LeetCode 2105. Watering Plants II
# int minimumRefill(int *plants, int plantsSize, int capacityA, int capacityB)
# 双指针模拟：A 从左往右、B 从右往左；相遇时只有剩余水更多的一方能浇水。
#
# System V AMD64 ABI: rdi = plants, esi = plantsSize
#                     edx = capacityA, ecx = capacityB

    .text
    .globl  minimumRefill
    .type   minimumRefill, @function
minimumRefill:
    xorl    %eax, %eax              # refills
    movl    %edx, %r8d              # canA
    movl    %ecx, %r9d              # canB
    xorl    %r10d, %r10d            # i
    movl    %esi, %r11d
    decl    %r11d                   # j

.Lmr_loop:
    cmpl    %r11d, %r10d
    jge     .Lmr_middle
    # A 浇水
    cmpl    (%rdi,%r10,4), %r8d
    jge     .Lmr_a_water
    incl    %eax
    movl    %edx, %r8d
.Lmr_a_water:
    subl    (%rdi,%r10,4), %r8d
    incl    %r10d
    # B 浇水
    cmpl    (%rdi,%r11,4), %r9d
    jge     .Lmr_b_water
    incl    %eax
    movl    %ecx, %r9d
.Lmr_b_water:
    subl    (%rdi,%r11,4), %r9d
    decl    %r11d
    jmp     .Lmr_loop

.Lmr_middle:
    jne     .Lmr_done               # i 大于 j，没有中间植物
    # i 等于 j：由剩余水量较多的人来浇
    movl    %r8d, %edx
    cmpl    %r9d, %edx
    cmovl   %r9d, %edx
    cmpl    (%rdi,%r10,4), %edx
    jge     .Lmr_done
    incl    %eax
.Lmr_done:
    ret
    .size   minimumRefill, .-minimumRefill

    .section .note.GNU-stack,"",@progbits