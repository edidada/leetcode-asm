; LeetCode 1534. Count Good Triplets
; int countGoodTriplets(int *arr, int arrSize, int a, int b, int c)
; 三重循环枚举所有 i < j < k，检查三个绝对值条件。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, edx = a, ecx = b, r8d = c

default rel

section .text
global countGoodTriplets
countGoodTriplets:
    push    rbx
    push    r12

    xor     eax, eax                ; count = 0
    xor     r9d, r9d                ; i = 0

.outer:
    cmp     r9d, esi
    jge     .done
    lea     r10d, [r9 + 1]          ; j = i + 1

.middle:
    cmp     r10d, esi
    jge     .next_i
    lea     r11d, [r10 + 1]         ; k = j + 1

.inner:
    cmp     r11d, esi
    jge     .next_j

    ; |arr[i] - arr[j]| <= a
    mov     ebx, dword [rdi + r9*4]
    sub     ebx, dword [rdi + r10*4]
    mov     r12d, ebx
    sar     r12d, 31
    xor     ebx, r12d
    sub     ebx, r12d               ; ebx = abs(diff)
    cmp     ebx, edx
    jg      .skip

    ; |arr[j] - arr[k]| <= b
    mov     ebx, dword [rdi + r10*4]
    sub     ebx, dword [rdi + r11*4]
    mov     r12d, ebx
    sar     r12d, 31
    xor     ebx, r12d
    sub     ebx, r12d
    cmp     ebx, ecx
    jg      .skip

    ; |arr[i] - arr[k]| <= c
    mov     ebx, dword [rdi + r9*4]
    sub     ebx, dword [rdi + r11*4]
    mov     r12d, ebx
    sar     r12d, 31
    xor     ebx, r12d
    sub     ebx, r12d
    cmp     ebx, r8d
    jg      .skip

    inc     eax

.skip:
    inc     r11d
    jmp     .inner

.next_j:
    inc     r10d
    jmp     .middle

.next_i:
    inc     r9d
    jmp     .outer

.done:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
