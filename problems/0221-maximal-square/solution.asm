; LeetCode 221. Maximal Square
; int maximalSquare(char **matrix, int rows, int cols)
; 二维 DP（行跨度 128 int）。
;
; System V AMD64 ABI: rdi = matrix, esi = rows, edx = cols

default rel

section .bss
align 16
ms_dp:
    resd 128 * 129

section .text
global maximalSquare
maximalSquare:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r13, rdi
    lea     r11, [rel ms_dp]
    xor     eax, eax
    mov     ecx, 128 * 129
    lea     rdi, [rel ms_dp]
.z:
    mov     dword [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .z
    mov     rdi, r13
    xor     r9d, r9d
    mov     r12d, 1
.i:
    cmp     r12d, esi
    jg      .done
    mov     eax, r12d
    dec     eax
    mov     r10, qword [rdi + rax * 8]
    mov     ecx, 1
.j:
    cmp     ecx, edx
    jg      .next_i
    movzx   eax, byte [r10 + rcx - 1]
    mov     ebx, r12d
    dec     ebx
    shl     ebx, 7
    add     ebx, ecx
    cmp     eax, 49
    jne     .zero
    mov     r8d, dword [r11 + rbx * 4 - 4]
    mov     ebp, dword [r11 + rbx * 4]
    mov     eax, dword [r11 + rbx * 4 + 508]
    cmp     ebp, r8d
    jle     .m1
    mov     ebp, r8d
.m1:
    cmp     eax, ebp
    jle     .m2
    mov     eax, ebp
.m2:
    inc     eax
    mov     dword [r11 + rbx * 4 + 512], eax
    cmp     eax, r9d
    jle     .j_next
    mov     r9d, eax
    jmp     .j_next
.zero:
    mov     dword [r11 + rbx * 4 + 512], 0
.j_next:
    inc     ecx
    jmp     .j
.next_i:
    inc     r12d
    jmp     .i
.done:
    mov     eax, r9d
    imul    eax, eax
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
