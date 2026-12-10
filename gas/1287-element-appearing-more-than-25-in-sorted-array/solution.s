# LeetCode 1287. Element Appearing More Than 25% In Sorted Array
# int findSpecialInteger(int *arr, int arrSize)
# 数组有序，因此相同元素连续出现。顺序统计每段长度，
# 一旦某段长度超过 arrSize / 4 就返回该值。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  findSpecialInteger
    .type   findSpecialInteger, @function
findSpecialInteger:
    movl    (%rdi), %eax            # 当前值
    movl    $1, %edx                # 当前段长度
    movl    %esi, %r8d
    shrl    $2, %r8d                # arrSize / 4
    movl    $1, %ecx

.Lfs_loop:
    cmpl    %esi, %ecx
    jge     .Lfs_done
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %eax, %r9d
    jne     .Lfs_new_run

    incl    %edx
    cmpl    %r8d, %edx
    jg      .Lfs_done
    jmp     .Lfs_next

.Lfs_new_run:
    movl    %r9d, %eax
    movl    $1, %edx
    cmpl    %r8d, %edx
    jg      .Lfs_done

.Lfs_next:
    incl    %ecx
    jmp     .Lfs_loop

.Lfs_done:
    ret
    .size   findSpecialInteger, .-findSpecialInteger

    .section .note.GNU-stack,"",@progbits