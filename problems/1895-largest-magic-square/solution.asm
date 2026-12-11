; LeetCode 1895. Largest Magic Square
; int largestMagicSquare(int** grid, int gridSize, int* gridColSize)
;
; 从最大边长往下枚举，检查每个方块的行和、列和、两条对角线和是否全部相等。

section .text
global largestMagicSquare
largestMagicSquare:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    sub     rsp, 48

    mov     rbx, rdi                 ; grid
    mov     r12d, esi                ; rows
    mov     eax, [rdx]               ; cols
    mov     r13d, eax
    mov     ebp, r12d
    cmp     ebp, r13d
    jle     .kmax
    mov     ebp, r13d
.kmax:
.kloop:
    cmp     ebp, 1
    jl      .none
    xor     r14d, r14d               ; i0
.i:
    mov     eax, r12d
    sub     eax, ebp
    cmp     r14d, eax
    jg      .inext
    xor     r15d, r15d               ; j0
.j:
    mov     eax, r13d
    sub     eax, ebp
    cmp     r15d, eax
    jg      .jnext
    mov     edi, r14d
    mov     esi, r15d
    mov     edx, ebp
    call    check95
    test    eax, eax
    jz      .jn
    mov     eax, ebp
    jmp     .ret
.jn:
    inc     r15d
    jmp     .j
.jnext:
    inc     r14d
    jmp     .i
.inext:
    dec     ebp
    jmp     .kloop
.none:
    mov     eax, 1
.ret:
    add     rsp, 48
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; edi = i0, esi = j0, edx = k；全等返回 1。需要 rbx = grid
check95:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    sub     rsp, 32
    mov     r14d, edi                ; i0
    mov     r15d, esi                ; j0
    mov     ebp, edx                 ; k
    ; 第一行和作为目标
    movsxd  rax, r14d
    mov     rdx, [rbx + rax*8]
    xor     r9d, r9d
    xor     r10d, r10d
.s1:
    cmp     r10d, ebp
    jge     .s1d
    mov     eax, r15d
    add     eax, r10d
    cdqe
    add     r9d, [rdx + rax*4]
    inc     r10d
    jmp     .s1
.s1d:
    ; 其余行
    mov     ecx, 1
.r:
    cmp     ecx, ebp
    jge     .rd
    mov     eax, r14d
    add     eax, ecx
    cdqe
    mov     rdx, [rbx + rax*8]
    xor     r10d, r10d
    xor     r11d, r11d
.rs:
    cmp     r11d, ebp
    jge     .rsd
    mov     eax, r15d
    add     eax, r11d
    cdqe
    add     r10d, [rdx + rax*4]
    inc     r11d
    jmp     .rs
.rsd:
    cmp     r10d, r9d
    jne     .bad
    inc     ecx
    jmp     .r
.rd:
    ; 列和
    xor     ecx, ecx
.c:
    cmp     ecx, ebp
    jge     .cd
    xor     r10d, r10d
    xor     r11d, r11d
.cs:
    cmp     r11d, ebp
    jge     .csd
    mov     eax, r14d
    add     eax, r11d
    cdqe
    mov     rdx, [rbx + rax*8]
    mov     eax, r15d
    add     eax, ecx
    cdqe
    add     r10d, [rdx + rax*4]
    inc     r11d
    jmp     .cs
.csd:
    cmp     r10d, r9d
    jne     .bad
    inc     ecx
    jmp     .c
.cd:
    ; 主对角线
    xor     r10d, r10d
    xor     r11d, r11d
.dg1:
    cmp     r11d, ebp
    jge     .dg1d
    mov     eax, r14d
    add     eax, r11d
    cdqe
    mov     rdx, [rbx + rax*8]
    mov     eax, r15d
    add     eax, r11d
    cdqe
    add     r10d, [rdx + rax*4]
    inc     r11d
    jmp     .dg1
.dg1d:
    cmp     r10d, r9d
    jne     .bad
    ; 副对角线
    xor     r10d, r10d
    xor     r11d, r11d
.dg2:
    cmp     r11d, ebp
    jge     .dg2d
    mov     eax, r14d
    add     eax, r11d
    cdqe
    mov     rdx, [rbx + rax*8]
    mov     eax, r15d
    add     eax, ebp
    sub     eax, r11d
    dec     eax
    cdqe
    add     r10d, [rdx + rax*4]
    inc     r11d
    jmp     .dg2
.dg2d:
    cmp     r10d, r9d
    jne     .bad
    mov     eax, 1
    jmp     .ret
.bad:
    xor     eax, eax
.ret:
    add     rsp, 32
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
