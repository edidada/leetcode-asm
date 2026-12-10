# LeetCode 1346. Check If N and Its Double Exist
# bool checkIfExist(int *arr, int arrSize)
# 双重循环枚举下标 i、j（i != j），检查 arr[i] == 2 * arr[j]。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax (0/1)

    .text
    .globl  checkIfExist
    .type   checkIfExist, @function
checkIfExist:
    xorl    %r8d, %r8d              # i
.Lce_outer:
    cmpl    %esi, %r8d
    jge     .Lce_false
    xorl    %r9d, %r9d              # j
.Lce_inner:
    cmpl    %esi, %r9d
    jge     .Lce_next_i
    cmpl    %r9d, %r8d
    je      .Lce_next_j
    movl    (%rdi,%r8,4), %eax
    movl    (%rdi,%r9,4), %ecx
    shll    $1, %ecx                # 2 * arr[j]
    cmpl    %ecx, %eax
    je      .Lce_true
.Lce_next_j:
    incl    %r9d
    jmp     .Lce_inner
.Lce_next_i:
    incl    %r8d
    jmp     .Lce_outer

.Lce_true:
    movl    $1, %eax
    ret
.Lce_false:
    xorl    %eax, %eax
    ret
    .size   checkIfExist, .-checkIfExist

    .section .note.GNU-stack,"",@progbits