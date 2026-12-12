; LeetCode 1292. Maximum Side Length of a Square with Sum <= Threshold
; int maxSideLength(int** mat, int matSize, int* matColSize, int threshold)
;
; 二维前缀和 + 对边长二分。元素非负 => 边长越小和越小，可行域单调。

section .bss
align 16
pre92: resd 90601

section .text
global maxSideLength
maxSideLength:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi                 ; rows
    mov     r13d, [rdx]               ; cols
    mov     r14d, ecx                 ; threshold
    lea     r15, [rel pre92]
    lea     eax, [r13d + 1]
    mov     [rsp], eax                ; stride

    ; ---- 二维前缀和 ----
    xor     ecx, ecx
.fi:
    cmp     ecx, r12d
    jge     .fb
    mov     rax, [rbx + rcx*8]
    xor     edx, edx
.fj:
    cmp     edx, r13d
    jge     .fin
    mov     r8d, ecx
    imul    r8d, [rsp]
    add     r8d, edx                  ; base0 = i*stride + j
    mov     r9d, [rax + rdx*4]
    add     r9d, [r15 + r8*4 + 4]
    mov     r10d, r8d
    add     r10d, [rsp]
    add     r9d, [r15 + r10*4]
    sub     r9d, [r15 + r8*4]
    mov     [r15 + r10*4 + 4], r9d
    inc     edx
    jmp     .fj
.fin:
    inc     ecx
    jmp     .fi

.fb:
    mov     eax, r12d
    cmp     r13d, eax
    jge     .hok
    mov     eax, r13d
.hok:
    mov     [rsp+16], eax             ; hi
    mov     dword [rsp+8], 1          ; lo
    xor     r11d, r11d                ; ans
.bs:
    mov     eax, [rsp+8]
    cmp     eax, [rsp+16]
    jg      .bd
    add     eax, [rsp+16]
    shr     eax, 1
    mov     r10d, eax                 ; mid
    mov     ecx, r10d                 ; i = mid
.ci:
    cmp     ecx, r12d
    jg      .no
    mov     edx, r10d                 ; j = mid
.cj:
    cmp     edx, r13d
    jg      .cin
    mov     eax, ecx
    imul    eax, [rsp]
    add     eax, edx                  ; idxA
    mov     esi, [r15 + rax*4]
    mov     edi, ecx
    sub     edi, r10d
    imul    edi, [rsp]
    add     edi, edx                  ; idxB
    sub     esi, [r15 + rdi*4]
    mov     r8d, eax
    sub     r8d, r10d                 ; idxC = idxA - s
    sub     esi, [r15 + r8*4]
    mov     r8d, edi
    sub     r8d, r10d                 ; idxD
    add     esi, [r15 + r8*4]
    cmp     esi, r14d
    jle     .yes
    inc     edx
    jmp     .cj
.cin:
    inc     ecx
    jmp     .ci
.yes:
    mov     r11d, r10d
    lea     eax, [r10d + 1]
    mov     [rsp+8], eax
    jmp     .bs
.no:
    lea     eax, [r10d - 1]
    mov     [rsp+16], eax
    jmp     .bs
.bd:
    mov     eax, r11d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits