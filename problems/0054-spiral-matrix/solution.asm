; LeetCode 54. Spiral Matrix
; int *spiralOrder(int **matrix, int m, int n, int *returnSize)
; 边界收缩法依次遍历四条边。
;
; System V AMD64 ABI: rdi = matrix, esi = m, edx = n, rcx = returnSize

default rel

section .bss
align 4
so_res:
    resd 10000

section .text
global spiralOrder
spiralOrder:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24
    mov     r12, rcx
    mov     r13, rdi
    mov     r14d, edx
    mov     r15d, esi
    lea     r8, [rel so_res]
    xor     r9d, r9d
    xor     ebx, ebx
    mov     eax, r15d
    dec     eax
    mov     dword [rsp], eax
    mov     dword [rsp + 4], 0
    mov     eax, r14d
    dec     eax
    mov     dword [rsp + 8], eax
.loop:
    mov     eax, ebx
    cmp     eax, dword [rsp]
    jg      .done
    mov     eax, dword [rsp + 4]
    cmp     eax, dword [rsp + 8]
    jg      .done
    mov     rax, qword [r13 + rbx * 8]
    mov     ecx, dword [rsp + 4]
.top:
    cmp     ecx, dword [rsp + 8]
    jg      .top_done
    mov     edx, dword [rax + rcx * 4]
    mov     dword [r8 + r9 * 4], edx
    inc     r9d
    inc     ecx
    jmp     .top
.top_done:
    inc     ebx
    mov     ecx, dword [rsp + 8]
    mov     edx, ebx
.right:
    cmp     edx, dword [rsp]
    jg      .right_done
    mov     rax, qword [r13 + rdx * 8]
    mov     esi, dword [rax + rcx * 4]
    mov     dword [r8 + r9 * 4], esi
    inc     r9d
    inc     edx
    jmp     .right
.right_done:
    dec     dword [rsp + 8]
    mov     eax, ebx
    cmp     eax, dword [rsp]
    jg      .done
    mov     eax, dword [rsp + 4]
    cmp     eax, dword [rsp + 8]
    jg      .done
    mov     edx, dword [rsp]
    mov     rax, qword [r13 + rdx * 8]
    mov     ecx, dword [rsp + 8]
.bottom:
    cmp     ecx, dword [rsp + 4]
    jl      .bottom_done
    mov     edx, dword [rax + rcx * 4]
    mov     dword [r8 + r9 * 4], edx
    inc     r9d
    dec     ecx
    jmp     .bottom
.bottom_done:
    dec     dword [rsp]
    mov     eax, ebx
    cmp     eax, dword [rsp]
    jg      .done
    mov     eax, dword [rsp + 4]
    cmp     eax, dword [rsp + 8]
    jg      .done
    mov     ecx, dword [rsp + 4]
    mov     edx, dword [rsp]
.left:
    cmp     edx, ebx
    jl      .left_done
    mov     rax, qword [r13 + rdx * 8]
    mov     esi, dword [rax + rcx * 4]
    mov     dword [r8 + r9 * 4], esi
    inc     r9d
    dec     edx
    jmp     .left
.left_done:
    inc     dword [rsp + 4]
    jmp     .loop
.done:
    mov     dword [r12], r9d
    mov     rax, r8
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
