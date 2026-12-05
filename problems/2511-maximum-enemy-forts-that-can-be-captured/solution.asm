; LeetCode 2511. Maximum Enemy Forts That Can Be Captured
; int captureForts(int *forts, int fortsSize)
; 记录上一个非零堡垒的值与下标。当相邻两个非零堡垒分别为 1 和 -1 时，
; 它们之间连续的空堡垒（0）就是一次可捕获的数量，取最大值。
;
; System V AMD64 ABI: rdi = forts, esi = fortsSize, 返回值 eax

default rel

section .text
global captureForts
captureForts:
    xor     r8d, r8d                ; previous non-zero value (0 = 无)
    xor     r9d, r9d                ; previous non-zero index
    xor     eax, eax                ; best captured
    xor     ecx, ecx                ; index

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, 1
    je      .non_zero
    cmp     edx, -1
    jne     .next

.non_zero:
    mov     r10d, r8d
    add     r10d, edx               ; 1 + (-1) == 0 表示方向相反
    jne     .update
    mov     r11d, ecx
    sub     r11d, r9d
    dec     r11d                    ; 中间 0 的数量
    cmp     r11d, eax
    jle     .update
    mov     eax, r11d

.update:
    mov     r8d, edx
    mov     r9d, ecx

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
