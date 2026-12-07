; LeetCode 2903. Find Indices With Index and Value Difference I
; int *findIndices(int *nums, int numsSize, int indexDifference,
;                  int valueDifference, int *returnSize)
; 暴力枚举 i 与 j >= i + indexDifference，返回第一组满足差值要求的下标。
;
; System V AMD64 ABI: edi = nums, esi = numsSize, edx = indexDifference,
;                     ecx = valueDifference, r8 = returnSize, 返回值 rax

default rel

section .bss
align 4
indices_result:
    resd 2

section .text
global findIndices
findIndices:
    mov     dword [r8], 2
    lea     r9, [rel indices_result]
    mov     dword [r9], -1
    mov     dword [r9 + 4], -1

    xor     eax, eax                ; i
.outer:
    cmp     eax, esi
    jge     .done
    mov     r10d, eax
    add     r10d, edx               ; j = i + indexDifference
.inner:
    cmp     r10d, esi
    jge     .next_i
    mov     r11d, dword [rdi + rax*4]
    sub     r11d, dword [rdi + r10*4]
    cmp     r11d, 0
    jge     .abs_done
    neg     r11d
.abs_done:
    cmp     r11d, ecx
    jge     .found
    inc     r10d
    jmp     .inner

.found:
    mov     dword [r9], eax
    mov     dword [r9 + 4], r10d
    jmp     .done
.next_i:
    inc     eax
    jmp     .outer

.done:
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
