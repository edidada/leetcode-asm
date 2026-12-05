; LeetCode 561. Array Partition
; int arrayPairSum(int *nums, int numsSize)
; 计数排序后取每对中较小的一个（即排序后下标为偶数的元素）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 4
partition_counts:
    resd 20001

section .text
global arrayPairSum
arrayPairSum:
    lea     r8, [rel partition_counts]
    xor     ecx, ecx
.zero:
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    cmp     ecx, 20001
    jl      .zero

    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .sum_start
    mov     eax, dword [rdi + rcx*4]
    add     eax, 10000
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.sum_start:
    xor     eax, eax                ; sum
    xor     edx, edx                ; pair toggle
    xor     ecx, ecx                ; value index

.sum_loop:
    cmp     ecx, 20001
    jge     .done
    mov     r9d, dword [r8 + rcx*4]
.repeat:
    test    r9d, r9d
    jz      .next_value
    test    edx, edx
    jnz     .skip_add
    lea     r10d, [rcx - 10000]
    add     eax, r10d
.skip_add:
    xor     edx, 1
    dec     r9d
    jmp     .repeat

.next_value:
    inc     ecx
    jmp     .sum_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
