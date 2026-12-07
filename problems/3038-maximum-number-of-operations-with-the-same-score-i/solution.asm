; LeetCode 3038. Maximum Number of Operations With the Same Score I
; int maxOperations(int *nums, int numsSize)
; 第一次操作的分数由前两个元素确定，之后只能不断删除接下来的两个元素，
; 统计相邻数对之和等于该分数的连续次数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxOperations
maxOperations:
    cmp     esi, 2
    jl      .zero

    mov     eax, dword [rdi]
    add     eax, dword [rdi + 4]     ; score
    mov     edx, 1                   ; count = 1
    mov     ecx, 2                   ; i = 2

.loop:
    lea     r8d, [rcx + 1]
    cmp     r8d, esi
    jge     .done
    mov     r9d, dword [rdi + rcx*4]
    add     r9d, dword [rdi + rcx*4 + 4]
    cmp     r9d, eax
    jne     .done
    inc     edx
    add     ecx, 2
    jmp     .loop

.done:
    mov     eax, edx
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
