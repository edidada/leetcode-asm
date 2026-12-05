; LeetCode 3270. Find the Key of the Numbers
; int generateKey(int num1, int num2, int num3)
; 把三个数都视为 4 位（不足补 0），key 的每一位是三个数该位的最小值。
;
; System V AMD64 ABI: edi = num1, esi = num2, edx = num3, 返回值 eax

default rel

section .text
global generateKey
generateKey:
    mov     r10d, edx                   ; num3
    mov     r11d, esi                   ; num2
    xor     r9d, r9d                    ; key
    mov     r8d, 1                      ; place value
    mov     ecx, 4                      ; four digit positions
    push    rbx

.loop:
    mov     eax, edi
    xor     edx, edx
    mov     esi, 10
    div     esi
    mov     edi, eax                    ; num1 /= 10
    mov     ebx, edx                    ; min = num1 % 10

    mov     eax, r11d
    xor     edx, edx
    div     esi
    mov     r11d, eax                   ; num2 /= 10
    cmp     edx, ebx
    jge     .min2_done
    mov     ebx, edx
.min2_done:

    mov     eax, r10d
    xor     edx, edx
    div     esi
    mov     r10d, eax                   ; num3 /= 10
    cmp     edx, ebx
    jge     .min3_done
    mov     ebx, edx
.min3_done:

    imul    ebx, r8d
    add     r9d, ebx
    imul    r8d, 10
    dec     ecx
    jnz     .loop

    mov     eax, r9d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
