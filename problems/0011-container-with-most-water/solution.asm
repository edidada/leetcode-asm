; LeetCode 11. Container With Most Water
; int maxArea(int *height, int heightSize)
; 双指针从两端向中间收缩，每次移动较短的一侧。
;
; System V AMD64 ABI: rdi = height, esi = heightSize, 返回值 eax

default rel

section .text
global maxArea
maxArea:
    xor     eax, eax                ; best = 0
    xor     ecx, ecx                ; left = 0
    lea     edx, [rsi - 1]          ; right = n - 1

.loop:
    cmp     ecx, edx
    jge     .done

    mov     r8d, dword [rdi + rcx*4]  ; left height
    mov     r9d, dword [rdi + rdx*4]  ; right height
    mov     r10d, r8d
    cmp     r10d, r9d
    cmovg   r10d, r9d                 ; min height

    mov     r11d, edx
    sub     r11d, ecx
    imul    r10d, r11d                ; area
    cmp     r10d, eax
    cmovg   eax, r10d

    cmp     r8d, r9d
    jle     .move_left
    dec     edx
    jmp     .loop

.move_left:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
