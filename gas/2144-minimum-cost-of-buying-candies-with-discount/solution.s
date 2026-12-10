# LeetCode 2144. Minimum Cost of Buying Candies With Discount
# int minimumCost(int *cost, int costSize)
# 升序排序后每买两颗最贵的就免费拿一颗，即从最大端开始跳过每组第三个。
#
# System V AMD64 ABI: rdi = cost, esi = costSize

    .text
    .globl  minimumCost
    .type   minimumCost, @function
minimumCost:
    call    .Lsort_int
    movl    %esi, %ecx
    decl    %ecx                    # 从最大端开始
    xorl    %eax, %eax              # 总花费
    xorl    %edx, %edx              # 组内计数
.Lmc_loop:
    cmpl    $0, %ecx
    jl      .Lmc_done
    cmpl    $2, %edx
    jne     .Lmc_add
    xorl    %edx, %edx
    jmp     .Lmc_next
.Lmc_add:
    addl    (%rdi,%rcx,4), %eax
    incl    %edx
.Lmc_next:
    decl    %ecx
    jmp     .Lmc_loop
.Lmc_done:
    ret
    .size   minimumCost, .-minimumCost

.Lsort_int:
    movl    $1, %ecx
.Lso_outer:
    cmpl    %esi, %ecx
    jge     .Lso_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lso_inner:
    cmpl    $0, %edx
    jl      .Lso_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lso_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lso_inner
.Lso_place:
    movl    %edx, %r9d
    incl    %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lso_outer
.Lso_done:
    ret

    .section .note.GNU-stack,"",@progbits