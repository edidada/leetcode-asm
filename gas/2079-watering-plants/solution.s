# LeetCode 2079. Watering Plants
# int wateringPlants(int *plants, int plantsSize, int capacity)
# 模拟：水量不足时回到河边装满，再走回当前植物，代价为 2*i。
#
# System V AMD64 ABI: rdi = plants, esi = plantsSize, edx = capacity

    .text
    .globl  wateringPlants
    .type   wateringPlants, @function
wateringPlants:
    xorl    %eax, %eax              # steps
    movl    %edx, %r8d              # water left
    xorl    %ecx, %ecx              # i
    testl   %esi, %esi
    jle     .Lwp_done

.Lwp_loop:
    cmpl    (%rdi,%rcx,4), %r8d
    jge     .Lwp_water
    leal    (%rcx,%rcx), %r9d       # 2 * i
    addl    %r9d, %eax              # walk back and forth
    movl    %edx, %r8d              # refill
.Lwp_water:
    subl    (%rdi,%rcx,4), %r8d
    incl    %eax                    # step to the next plant
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lwp_loop

.Lwp_done:
    ret
    .size   wateringPlants, .-wateringPlants

    .section .note.GNU-stack,"",@progbits