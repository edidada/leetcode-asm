# LeetCode 3074. Apple Redistribution into Boxes
# int minimumBoxes(int *apple, int appleSize, int *capacity, int capacitySize)
# 统计苹果总数，将箱子容量升序排序后从大到小累加，直到装下所有苹果。
#
# System V AMD64 ABI: rdi = apple, esi = appleSize,
#                     rdx = capacity, ecx = capacitySize

    .text
    .globl  minimumBoxes
    .type   minimumBoxes, @function
minimumBoxes:
    xorl    %r8d, %r8d              # 苹果总数
    xorl    %eax, %eax
.Lmb_sum:
    cmpl    %esi, %eax
    jge     .Lmb_sum_done
    addl    (%rdi,%rax,4), %r8d
    incl    %eax
    jmp     .Lmb_sum

.Lmb_sum_done:
    movl    %r8d, %r10d             # 保存苹果总数
    movq    %rdx, %rdi              # capacity
    movl    %ecx, %esi              # capacitySize
    subq    $8, %rsp
    call    .Lsort_i32
    addq    $8, %rsp

    xorl    %eax, %eax              # 已使用的箱子数
    xorl    %r8d, %r8d              # 已覆盖的容量
    movl    %esi, %ecx
    decl    %ecx                    # 从最大容量开始
.Lmb_loop:
    cmpl    %r10d, %r8d
    jge     .Lmb_done
    cmpl    $0, %ecx
    jl      .Lmb_done
    addl    (%rdi,%rcx,4), %r8d
    decl    %ecx
    incl    %eax
    jmp     .Lmb_loop

.Lmb_done:
    ret
    .size   minimumBoxes, .-minimumBoxes

# 插入排序：rdi = 数组, esi = 长度，按升序原地排序
.Lsort_i32:
    movl    $1, %ecx
.Lsi_outer:
    cmpl    %esi, %ecx
    jge     .Lsi_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lsi_inner:
    cmpl    $0, %edx
    jl      .Lsi_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi_inner
.Lsi_place:
    leal    1(%rdx), %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi_outer
.Lsi_done:
    ret

    .section .note.GNU-stack,"",@progbits