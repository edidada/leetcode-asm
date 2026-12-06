; LeetCode 1385. Find the Distance Value Between Two Arrays
; int findTheDistanceValue(int *arr1, int arr1Size, int *arr2, int arr2Size, int d)
; 对 arr1 的每个元素，检查是否与 arr2 的所有元素都满足 |a-b| > d。
;
; System V AMD64 ABI: rdi = arr1, esi = arr1Size, rdx = arr2,
;                     ecx = arr2Size, r8d = d

default rel

section .text
global findTheDistanceValue
findTheDistanceValue:
    push    rbx
    xor     eax, eax                ; count
    xor     r9d, r9d                ; i
.outer:
    cmp     r9d, esi
    jge     .done
    mov     r10d, dword [rdi + r9*4]
    xor     r11d, r11d              ; j
.inner:
    cmp     r11d, ecx
    jge     .good
    mov     ebx, r10d
    sub     ebx, dword [rdx + r11*4]
    cmp     ebx, r8d
    jg      .next_j
    neg     ebx
    cmp     ebx, r8d
    jg      .next_j
    jmp     .next_i
.next_j:
    inc     r11d
    jmp     .inner
.good:
    inc     eax
.next_i:
    inc     r9d
    jmp     .outer
.done:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
