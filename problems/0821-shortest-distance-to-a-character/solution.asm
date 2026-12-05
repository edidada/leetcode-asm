; LeetCode 821. Shortest Distance to a Character
; int *shortestToChar(char *s, char c, int *returnSize)
; 先从左向右记录最近目标字符距离，再从右向左取更小值。
;
; System V AMD64 ABI: rdi = s, sil = c, rdx = returnSize

default rel

section .bss
align 4
distance_result:
    resd 10000

section .text
global shortestToChar
shortestToChar:
    lea     r8, [rel distance_result]
    mov     r9b, sil                ; target char
    xor     ecx, ecx
.find_end:
    cmp     byte [rdi + rcx], 0
    je      .have_length
    inc     ecx
    jmp     .find_end

.have_length:
    mov     dword [rdx], ecx
    test    ecx, ecx
    jz      .done
    mov     r10d, -100000           ; last seen
    xor     ecx, ecx
.forward:
    cmp     byte [rdi + rcx], r9b
    jne     .forward_store
    mov     r10d, ecx
.forward_store:
    mov     eax, ecx
    sub     eax, r10d
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    cmp     ecx, dword [rdx]
    jl      .forward

    mov     r10d, 100000
    mov     ecx, dword [rdx]
    dec     ecx
.backward:
    test    ecx, ecx
    js      .done
    cmp     byte [rdi + rcx], r9b
    jne     .backward_store
    mov     r10d, ecx
.backward_store:
    mov     eax, r10d
    sub     eax, ecx
    mov     r11d, dword [r8 + rcx*4]
    cmp     eax, r11d
    cmovl   r11d, eax
    mov     dword [r8 + rcx*4], r11d
    dec     ecx
    jmp     .backward

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
