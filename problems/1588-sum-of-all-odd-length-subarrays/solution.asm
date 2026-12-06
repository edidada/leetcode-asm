; LeetCode 1588. Sum of All Odd Length Subarrays
; int sumOddLengthSubarrays(int *arr, int arrSize)
; 枚举所有奇数长度窗口并累加窗口和，时间复杂度 O(n^2)。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

default rel

section .text
global sumOddLengthSubarrays
sumOddLengthSubarrays:
    xor     eax, eax                ; total = 0
    mov     r8d, 1                  ; len = 1

.outer:
    cmp     r8d, esi
    jg      .done
    mov     r9d, esi
    sub     r9d, r8d                ; last start = n - len
    xor     ecx, ecx                ; start = 0

.inner:
    cmp     ecx, r9d
    jg      .next_len
    xor     edx, edx                ; offset = 0
    xor     r10d, r10d              ; window sum = 0

.sum:
    cmp     edx, r8d
    jge     .add
    mov     r11d, ecx
    add     r11d, edx
    mov     r11d, dword [rdi + r11*4]
    add     r10d, r11d
    inc     edx
    jmp     .sum

.add:
    add     eax, r10d
    inc     ecx
    jmp     .inner

.next_len:
    add     r8d, 2
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
