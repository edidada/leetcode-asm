; LeetCode 1539. Kth Missing Positive Number
; int findKthPositive(int *arr, int arrSize, int k)
; 顺序扫描递增数组，累计每个元素之前缺失的正整数个数，定位第 k 个缺失值。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k

default rel

section .text
global findKthPositive
findKthPositive:
    mov     eax, edx                ; remaining k
    xor     edx, edx                ; prev = 0
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    mov     r9d, r8d
    sub     r9d, edx
    dec     r9d                     ; missing count in (prev, arr[i])
    cmp     eax, r9d
    jle     .done                   ; answer lies in this gap
    sub     eax, r9d
    mov     edx, r8d                ; prev = arr[i]
    inc     ecx
    jmp     .loop

.done:
    add     eax, edx                ; prev + remaining k
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
