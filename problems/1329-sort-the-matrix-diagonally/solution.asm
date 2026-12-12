; LeetCode 1329. Sort the Matrix Diagonally
; int** diagonalSort(int** mat, int matSize, int* matColSize,
;                    int* returnSize, int** returnColumnSizes)
;
; 复制矩阵后，对每条从「首行」和「首列」出发的对角线取数、插入排序、写回。

extern malloc

section .bss
align 16
buf29: resd 128

section .text
global diagonalSort
diagonalSort:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 88

    mov     rbx, rdi
    mov     r12d, esi                 ; rows
    mov     eax, [rdx]
    mov     [rsp], eax                ; cols
    mov     [rsp+8], rcx
    mov     [rsp+16], r8

    mov     edi, r12d
    shl     edi, 2
    call    malloc wrt ..plt
    mov     r15, rax
    mov     rdx, [rsp+16]
    mov     [rdx], rax
    xor     ecx, ecx
.frc:
    cmp     ecx, r12d
    jge     .mkres
    mov     edx, [rsp]
    mov     [r15 + rcx*4], edx
    inc     ecx
    jmp     .frc
.mkres:
    mov     edi, r12d
    shl     edi, 3
    call    malloc wrt ..plt
    mov     [rsp+24], rax
    mov     r14, rax
    mov     rdx, [rsp+8]
    mov     [rdx], r12d

    xor     ebp, ebp
.row:
    cmp     ebp, r12d
    jge     .diagloop
    mov     edi, [rsp]
    shl     edi, 2
    call    malloc wrt ..plt
    mov     [r14 + rbp*8], rax
    mov     rsi, [rbx + rbp*8]
    mov     rdi, rax
    mov     ecx, [rsp]
    cld
    rep movsd
    inc     ebp
    jmp     .row

.diagloop:
    mov     eax, [rsp]
    add     eax, r12d
    dec     eax
    mov     [rsp+40], eax             ; 对角线总数
    xor     r13d, r13d
.diag:
    cmp     r13d, [rsp+40]
    jge     .done
    mov     eax, [rsp]
    cmp     r13d, eax
    jge     .second
    mov     dword [rsp+32], 0
    mov     [rsp+36], r13d
    jmp     .gather
.second:
    mov     edx, r13d
    sub     edx, eax
    inc     edx
    mov     [rsp+32], edx
    mov     dword [rsp+36], 0

.gather:
    xor     ecx, ecx
    mov     r8d, [rsp+32]
    mov     r9d, [rsp+36]
.g1:
    cmp     r8d, r12d
    jge     .gsort
    cmp     r9d, [rsp]
    jge     .gsort
    mov     rax, [r14 + r8*8]
    mov     edx, [rax + r9*4]
    lea     r11, [rel buf29]
    mov     [r11 + rcx*4], edx
    inc     ecx
    inc     r8d
    inc     r9d
    jmp     .g1

.gsort:
    mov     r10d, 1
.oi:
    cmp     r10d, ecx
    jge     .wback
    lea     r11, [rel buf29]
    mov     r8d, [r11 + r10*4]
    mov     r9d, r10d
.pk:
    test    r9d, r9d
    jle     .pl
    mov     edx, r9d
    dec     edx
    mov     eax, [r11 + rdx*4]
    cmp     eax, r8d
    jle     .pl
    mov     [r11 + rdx*4 + 4], eax
    dec     r9d
    jmp     .pk
.pl:
    mov     [r11 + r9*4], r8d
    inc     r10d
    jmp     .oi

.wback:
    mov     r8d, [rsp+32]
    mov     r9d, [rsp+36]
    xor     r10d, r10d
.w1:
    cmp     r8d, r12d
    jge     .dn
    cmp     r9d, [rsp]
    jge     .dn
    mov     rax, [r14 + r8*8]
    lea     r11, [rel buf29]
    mov     edx, [r11 + r10*4]
    mov     [rax + r9*4], edx
    inc     r10d
    inc     r8d
    inc     r9d
    jmp     .w1
.dn:
    inc     r13d
    jmp     .diag
.done:
    mov     rax, r14
    add     rsp, 88
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits