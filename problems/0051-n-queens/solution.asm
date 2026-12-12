; LeetCode 51. N-Queens
; char ***solveNQueens(int n, int *returnSize, int **returnColumnSizes)

default rel

extern malloc

%define MAXSOL 400
%define MAXN 16

section .bss
align 8
qn_n:      resd 1
qn_solcnt: resd 1
qn_col:    resd MAXN
qn_d1:     resd 32
qn_d2:     resd 32
qn_path:   resd MAXN
qn_sols:   resd MAXSOL * MAXN

section .text

; qn_rec(edi = row)
qn_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    xor     r13d, r13d
.cl:
    cmp     r13d, [rel qn_n]
    jge     .done
    lea     rax, [rel qn_col]
    movsxd  rcx, r13d
    cmp     dword [rax + rcx*4], 0
    jne     .next
    mov     edx, r12d
    add     edx, r13d
    lea     rax, [rel qn_d1]
    movsxd  rcx, edx
    cmp     dword [rax + rcx*4], 0
    jne     .next
    mov     edx, r12d
    sub     edx, r13d
    add     edx, [rel qn_n]
    dec     edx
    lea     rax, [rel qn_d2]
    movsxd  rcx, edx
    cmp     dword [rax + rcx*4], 0
    jne     .next

    lea     rax, [rel qn_col]
    movsxd  rcx, r13d
    mov     dword [rax + rcx*4], 1
    mov     edx, r12d
    add     edx, r13d
    lea     rax, [rel qn_d1]
    movsxd  rcx, edx
    mov     dword [rax + rcx*4], 1
    mov     edx, r12d
    sub     edx, r13d
    add     edx, [rel qn_n]
    dec     edx
    lea     rax, [rel qn_d2]
    movsxd  rcx, edx
    mov     dword [rax + rcx*4], 1
    lea     rax, [rel qn_path]
    movsxd  rcx, r12d
    mov     [rax + rcx*4], r13d

    mov     eax, [rel qn_n]
    dec     eax
    cmp     r12d, eax
    jl      .recurse

    mov     eax, [rel qn_solcnt]
    imul    edx, eax, MAXN
    lea     rsi, [rel qn_sols]
    movsxd  rdx, edx
    lea     rsi, [rsi + rdx*4]
    lea     rdi, [rel qn_path]
    xor     ecx, ecx
.cp:
    cmp     ecx, [rel qn_n]
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rsi + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     eax, [rel qn_solcnt]
    inc     eax
    mov     [rel qn_solcnt], eax
    jmp     .undo
.recurse:
    mov     edi, r12d
    inc     edi
    call    qn_rec
.undo:
    lea     rax, [rel qn_col]
    movsxd  rcx, r13d
    mov     dword [rax + rcx*4], 0
    mov     edx, r12d
    add     edx, r13d
    lea     rax, [rel qn_d1]
    movsxd  rcx, edx
    mov     dword [rax + rcx*4], 0
    mov     edx, r12d
    sub     edx, r13d
    add     edx, [rel qn_n]
    dec     edx
    lea     rax, [rel qn_d2]
    movsxd  rcx, edx
    mov     dword [rax + rcx*4], 0
.next:
    inc     r13d
    jmp     .cl
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global solveNQueens
solveNQueens:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     [rel qn_n], edi
    mov     r12, rsi
    mov     r13, rdx

    lea     rdi, [rel qn_col]
    xor     eax, eax
    mov     ecx, MAXN
    rep stosd
    lea     rdi, [rel qn_d1]
    mov     ecx, 32
    rep stosd
    lea     rdi, [rel qn_d2]
    mov     ecx, 32
    rep stosd
    lea     rdi, [rel qn_sols]
    mov     ecx, MAXSOL * MAXN
    rep stosd
    mov     dword [rel qn_solcnt], 0

    xor     edi, edi
    call    qn_rec

    mov     eax, [rel qn_solcnt]
    mov     edi, eax
    shl     edi, 3
    test    edi, edi
    jnz     .o1
    mov     edi, 8
.o1:
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     eax, [rel qn_solcnt]
    mov     edi, eax
    shl     edi, 2
    test    edi, edi
    jnz     .o2
    mov     edi, 4
.o2:
    call    malloc wrt ..plt
    mov     r14, rax

    xor     r15d, r15d
.sl:
    cmp     r15d, [rel qn_solcnt]
    jge     .sfill
    mov     eax, [rel qn_n]
    mov     edi, eax
    shl     edi, 3
    call    malloc wrt ..plt
    mov     rdx, rax
    movsxd  rcx, r15d
    mov     [rbx + rcx*8], rdx
    mov     eax, [rel qn_n]
    mov     [r14 + rcx*4], eax
    mov     dword [rsp], 0
.rowl:
    mov     eax, [rsp]
    cmp     eax, [rel qn_n]
    jge     .snext
    mov     edi, [rel qn_n]
    inc     edi
    call    malloc wrt ..plt
    mov     rsi, rax
    xor     ecx, ecx
.fd:
    cmp     ecx, [rel qn_n]
    jge     .fdone
    movsxd  rax, ecx
    mov     byte [rsi + rax], 46
    inc     ecx
    jmp     .fd
.fdone:
    mov     eax, r15d
    imul    eax, eax, MAXN
    add     eax, [rsp]
    movsxd  rax, eax
    lea     rdi, [rel qn_sols]
    mov     edx, [rdi + rax*4]
    movsxd  rcx, edx
    mov     byte [rsi + rcx], 81
    mov     ecx, [rel qn_n]
    movsxd  rcx, ecx
    mov     byte [rsi + rcx], 0
    movsxd  rax, r15d
    mov     rdi, [rbx + rax*8]
    movsxd  rax, dword [rsp]
    mov     [rdi + rax*8], rsi
    inc     dword [rsp]
    jmp     .rowl
.snext:
    inc     r15d
    jmp     .sl

.sfill:
    mov     eax, [rel qn_solcnt]
    mov     [r12], eax
    mov     [r13], r14
    mov     rax, rbx

    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

