; LeetCode 59. Spiral Matrix II
; int *generateMatrix(int n, int *returnSize)
; 边界收缩填数，返回展平的 n*n 数组。
;
; System V AMD64 ABI: edi = n, rsi = returnSize

default rel

section .bss
align 4
gm_res:
    resd 4096

section .text
global generateMatrix
generateMatrix:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 24
    mov     r12, rsi
    mov     r13d, edi
    lea     r8, [rel gm_res]
    mov     eax, r13d
    imul    eax, r13d
    mov     dword [r12], eax
    xor     ebx, ebx
    mov     eax, r13d
    dec     eax
    mov     dword [rsp], eax
    mov     dword [rsp + 4], 0
    mov     dword [rsp + 8], eax
    mov     r9d, 1
.loop:
    mov     eax, ebx
    cmp     eax, dword [rsp]
    jg      .done
    mov     eax, dword [rsp + 4]
    cmp     eax, dword [rsp + 8]
    jg      .done
    mov     ecx, dword [rsp + 4]
.top:
    cmp     ecx, dword [rsp + 8]
    jg      .top_done
    mov     eax, ebx
    imul    eax, r13d
    add     eax, ecx
    mov     dword [r8 + rax * 4], r9d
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
    mov     eax, edx
    imul    eax, r13d
    add     eax, ecx
    mov     dword [r8 + rax * 4], r9d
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
    mov     ecx, dword [rsp + 8]
.bottom:
    cmp     ecx, dword [rsp + 4]
    jl      .bottom_done
    mov     eax, edx
    imul    eax, r13d
    add     eax, ecx
    mov     dword [r8 + rax * 4], r9d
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
    mov     eax, edx
    imul    eax, r13d
    add     eax, ecx
    mov     dword [r8 + rax * 4], r9d
    inc     r9d
    dec     edx
    jmp     .left
.left_done:
    inc     dword [rsp + 4]
    jmp     .loop
.done:
    mov     rax, r8
    add     rsp, 24
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
