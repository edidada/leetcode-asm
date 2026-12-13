; LeetCode 498. Diagonal Traverse
; int *findDiagonalOrder(int **mat, int matSize, int *matColSize, int *returnSize)

default rel

extern malloc

section .text

global findDiagonalOrder
findDiagonalOrder:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     r12, rdi                 ; mat
    mov     r13d, esi                ; m
    mov     r14d, [rdx]              ; n
    mov     r15, rcx                 ; returnSize

    mov     eax, r13d
    imul    eax, r14d                ; total
    mov     [rsp], eax
    mov     [r15], eax
    movsxd  rdi, eax
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbp, rax

    xor     ebx, ebx                 ; k
    xor     r8d, r8d                 ; r
    xor     r9d, r9d                 ; c
    mov     dword [rsp + 8], 1       ; dir = up
.loop:
    cmp     ebx, [rsp]
    jge     .done
    movsxd  rax, r8d
    mov     rdx, [r12 + rax*8]
    movsxd  rax, r9d
    mov     edx, [rdx + rax*4]
    movsxd  rax, ebx
    mov     [rbp + rax*4], edx
    inc     ebx
    cmp     dword [rsp + 8], 0
    je      .down
    ; 向右上
    test    r8d, r8d
    jle     .up_edge
    lea     eax, [r9 + 1]
    cmp     eax, r14d
    jge     .up_edge
    dec     r8d
    inc     r9d
    jmp     .loop
.up_edge:
    mov     dword [rsp + 8], 0
    lea     eax, [r9 + 1]
    cmp     eax, r14d
    jge     .up_down_r
    inc     r9d
    jmp     .loop
.up_down_r:
    inc     r8d
    jmp     .loop
.down:
    lea     eax, [r8 + 1]
    cmp     eax, r13d
    jge     .down_edge
    test    r9d, r9d
    jle     .down_edge
    inc     r8d
    dec     r9d
    jmp     .loop
.down_edge:
    mov     dword [rsp + 8], 1
    lea     eax, [r8 + 1]
    cmp     eax, r13d
    jge     .down_right
    inc     r8d
    jmp     .loop
.down_right:
    inc     r9d
    jmp     .loop
.done:
    mov     rax, rbp
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret