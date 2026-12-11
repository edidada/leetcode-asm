# LeetCode 2903. Find Indices With Index and Value Difference I
# int *findIndices(int *nums, int numsSize, int indexDifference,
#                  int valueDifference, int *returnSize)
# 暴力枚举 i 与 j >= i + indexDifference，返回第一组满足差值要求的下标。
#
# System V AMD64 ABI: edi = nums, esi = numsSize, edx = indexDifference,
#                     ecx = valueDifference, r8 = returnSize, 返回值 rax

    .text
    .globl  findIndices
    .type   findIndices, @function
findIndices:
    movl    $2, (%r8)
    leaq    indices_result(%rip), %r9
    movl    $-1, (%r9)
    movl    $-1, 4(%r9)

    xorl    %eax, %eax              # i
.Lfi_outer:
    cmpl    %esi, %eax
    jge     .Lfi_done
    movl    %eax, %r10d
    addl    %edx, %r10d             # j = i + indexDifference
.Lfi_inner:
    cmpl    %esi, %r10d
    jge     .Lfi_next_i
    movl    (%rdi,%rax,4), %r11d
    subl    (%rdi,%r10,4), %r11d
    cmpl    $0, %r11d
    jge     .Lfi_abs_done
    negl    %r11d
.Lfi_abs_done:
    cmpl    %ecx, %r11d
    jge     .Lfi_found
    incl    %r10d
    jmp     .Lfi_inner

.Lfi_found:
    movl    %eax, (%r9)
    movl    %r10d, 4(%r9)
    jmp     .Lfi_done
.Lfi_next_i:
    incl    %eax
    jmp     .Lfi_outer

.Lfi_done:
    movq    %r9, %rax
    ret
    .size   findIndices, .-findIndices

    .bss
    .align  4
indices_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits