; LeetCode 84. Largest Rectangle in Histogram
; int largestRectangleArea(int *heights, int heightsSize)
; 单调栈。
;
; System V AMD64 ABI: rdi = heights, esi = n

default rel

section .bss
align 4
lr_stack:
    resd 10002

section .text
global largestRectangleArea
largestRectangleArea:
    push    rbx
    lea     r8, [rel lr_stack]
    xor     r9d, r9d
    xor     r10d, r10d
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jg      .done
    xor     edx, edx
    cmp     ecx, esi
    jge     .cur_ready
    mov     edx, dword [rdi + rcx * 4]
.cur_ready:
.pop:
    test    r9d, r9d
    jz      .push
    mov     eax, dword [r8 + r9 * 4 - 4]
    mov     r11d, dword [rdi + rax * 4]
    cmp     r11d, edx
    jle     .push
    dec     r9d
    mov     ebx, r11d
    test    r9d, r9d
    jz      .width_all
    mov     r11d, dword [r8 + r9 * 4 - 4]
    mov     eax, ecx
    sub     eax, r11d
    dec     eax
    jmp     .area
.width_all:
    mov     eax, ecx
.area:
    imul    ebx, eax
    cmp     ebx, r10d
    jle     .pop
    mov     r10d, ebx
    jmp     .pop
.push:
    mov     dword [r8 + r9 * 4], ecx
    inc     r9d
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r10d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
