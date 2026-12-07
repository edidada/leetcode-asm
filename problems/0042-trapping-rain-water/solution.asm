; LeetCode 42. Trapping Rain Water
; int trap(int *height, int heightSize)
; 双指针 + 左右最大高度，每步结算较矮一侧。
;
; System V AMD64 ABI

default rel

section .text
global trap
trap:
    xor     eax, eax
    xor     r8d, r8d
    mov     r9d, esi
    dec     r9d
    xor     r10d, r10d
    xor     r11d, r11d
.loop:
    cmp     r8d, r9d
    jge     .done
    mov     edx, dword [rdi + r8 * 4]
    mov     ecx, dword [rdi + r9 * 4]
    cmp     edx, ecx
    jge     .right
    cmp     edx, r10d
    jle     .lm
    mov     r10d, edx
.lm:
    mov     ecx, r10d
    sub     ecx, edx
    add     eax, ecx
    inc     r8d
    jmp     .loop
.right:
    cmp     ecx, r11d
    jle     .rm
    mov     r11d, ecx
.rm:
    mov     edx, r11d
    sub     edx, ecx
    add     eax, edx
    dec     r9d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
