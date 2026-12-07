; LeetCode 3025. Find the Number of Ways to Place People I
; int numberOfPairs(int **points, int pointsSize, int *pointsColSize)
; 枚举 Alice(i) 在左上、Bob(j) 在右下的点对，再枚举所有其他点，
; 判断是否落在闭矩形内。O(n^3)。
;
; System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize,
; 返回值 eax

default rel

section .text
global numberOfPairs
numberOfPairs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                ; points
    mov     r13d, esi               ; n
    xor     ebx, ebx                ; 答案
    xor     r14d, r14d              ; i

.i_loop:
    cmp     r14d, r13d
    jge     .done
    xor     r15d, r15d              ; j
.j_loop:
    cmp     r15d, r13d
    jge     .next_i
    cmp     r14d, r15d
    je      .next_j

    mov     rax, qword [r12 + r14*8]
    mov     ecx, dword [rax]        ; xi
    mov     edx, dword [rax + 4]    ; yi
    mov     rax, qword [r12 + r15*8]
    mov     esi, dword [rax]        ; xj
    mov     edi, dword [rax + 4]    ; yj

    cmp     ecx, esi
    jg      .next_j                 ; 需要 xi <= xj
    cmp     edx, edi
    jl      .next_j                 ; 需要 yi >= yj

    mov     dword [rsp], ecx        ; xi
    mov     dword [rsp + 4], edx    ; yi
    mov     dword [rsp + 8], esi    ; xj
    mov     dword [rsp + 12], edi   ; yj

    xor     ebp, ebp                ; k
.k_loop:
    cmp     ebp, r13d
    jge     .valid
    cmp     ebp, r14d
    je      .next_k
    cmp     ebp, r15d
    je      .next_k

    mov     rax, qword [r12 + rbp*8]
    mov     ecx, dword [rax]        ; xk
    mov     edx, dword [rax + 4]    ; yk
    cmp     ecx, dword [rsp]
    jl      .next_k
    cmp     ecx, dword [rsp + 8]
    jg      .next_k
    cmp     edx, dword [rsp + 4]
    jg      .next_k
    cmp     edx, dword [rsp + 12]
    jl      .next_k
    jmp     .next_j                 ; 矩形内有点，非法
.next_k:
    inc     ebp
    jmp     .k_loop

.valid:
    inc     ebx
.next_j:
    inc     r15d
    jmp     .j_loop
.next_i:
    inc     r14d
    jmp     .i_loop

.done:
    mov     eax, ebx
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
