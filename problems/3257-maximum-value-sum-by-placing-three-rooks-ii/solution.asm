; LeetCode 3257. Maximum Value Sum by Placing Three Rooks II
; long long maximumValueSum(int **board, int boardSize, int *boardColSize)
; 选出 3 个互不同行、互不同列的格子使和最大。
; 关键剪枝：最优解中每个格子一定是所在行的前 3 大，也一定是所在列的前 3 大。
; 取“行前 3”与“列前 3”的交集，只保留其中值最大的 9 个候选，
; 枚举候选三元组即可。
;
; System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize

default rel

section .bss
align 8
row_tc:
    resd 1536
col_tr:
    resd 1536
cand_val:
    resq 16
cand_r:
    resd 16
cand_c:
    resd 16
cand_n:
    resd 1

section .text
global maximumValueSum
maximumValueSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     r12, rdi                ; board
    mov     r13d, esi               ; m
    mov     r14d, dword [rdx]       ; n

    ; ---------- 每行前 3 大的列 ----------
    xor     ebx, ebx                ; i
.p1_row:
    cmp     ebx, r13d
    jge     .p1_done
    mov     rax, 0x8000000000000000
    mov     qword [rsp], rax
    mov     qword [rsp + 8], rax
    mov     qword [rsp + 16], rax
    mov     dword [rsp + 24], -1
    mov     dword [rsp + 28], -1
    mov     dword [rsp + 32], -1
    mov     rdx, [r12 + rbx*8]
    xor     ebp, ebp
.p1_col:
    cmp     ebp, r14d
    jge     .p1_col_done
    movsxd  rax, dword [rdx + rbp*4]
    cmp     rax, qword [rsp]
    jle     .p1_try1
    mov     rcx, qword [rsp + 8]
    mov     qword [rsp + 16], rcx
    mov     ecx, dword [rsp + 28]
    mov     dword [rsp + 32], ecx
    mov     rcx, qword [rsp]
    mov     qword [rsp + 8], rcx
    mov     ecx, dword [rsp + 24]
    mov     dword [rsp + 28], ecx
    mov     qword [rsp], rax
    mov     dword [rsp + 24], ebp
    jmp     .p1_next
.p1_try1:
    cmp     rax, qword [rsp + 8]
    jle     .p1_try2
    mov     rcx, qword [rsp + 8]
    mov     qword [rsp + 16], rcx
    mov     ecx, dword [rsp + 28]
    mov     dword [rsp + 32], ecx
    mov     qword [rsp + 8], rax
    mov     dword [rsp + 28], ebp
    jmp     .p1_next
.p1_try2:
    cmp     rax, qword [rsp + 16]
    jle     .p1_next
    mov     qword [rsp + 16], rax
    mov     dword [rsp + 32], ebp
.p1_next:
    inc     ebp
    jmp     .p1_col
.p1_col_done:
    lea     edx, [rbx + rbx*2]
    lea     rdi, [rel row_tc]
    mov     eax, dword [rsp + 24]
    mov     dword [rdi + rdx*4], eax
    mov     eax, dword [rsp + 28]
    mov     dword [rdi + rdx*4 + 4], eax
    mov     eax, dword [rsp + 32]
    mov     dword [rdi + rdx*4 + 8], eax
    inc     ebx
    jmp     .p1_row
.p1_done:

    ; ---------- 每列前 3 大的行 ----------
    xor     ebp, ebp                ; j
.p2_col:
    cmp     ebp, r14d
    jge     .p2_done
    mov     rax, 0x8000000000000000
    mov     qword [rsp], rax
    mov     qword [rsp + 8], rax
    mov     qword [rsp + 16], rax
    mov     dword [rsp + 24], -1
    mov     dword [rsp + 28], -1
    mov     dword [rsp + 32], -1
    xor     ebx, ebx                ; i
.p2_row:
    cmp     ebx, r13d
    jge     .p2_row_done
    mov     rdx, [r12 + rbx*8]
    movsxd  rax, dword [rdx + rbp*4]
    cmp     rax, qword [rsp]
    jle     .p2_try1
    mov     rcx, qword [rsp + 8]
    mov     qword [rsp + 16], rcx
    mov     ecx, dword [rsp + 28]
    mov     dword [rsp + 32], ecx
    mov     rcx, qword [rsp]
    mov     qword [rsp + 8], rcx
    mov     ecx, dword [rsp + 24]
    mov     dword [rsp + 28], ecx
    mov     qword [rsp], rax
    mov     dword [rsp + 24], ebx
    jmp     .p2_next
.p2_try1:
    cmp     rax, qword [rsp + 8]
    jle     .p2_try2
    mov     rcx, qword [rsp + 8]
    mov     qword [rsp + 16], rcx
    mov     ecx, dword [rsp + 28]
    mov     dword [rsp + 32], ecx
    mov     qword [rsp + 8], rax
    mov     dword [rsp + 28], ebx
    jmp     .p2_next
.p2_try2:
    cmp     rax, qword [rsp + 16]
    jle     .p2_next
    mov     qword [rsp + 16], rax
    mov     dword [rsp + 32], ebx
.p2_next:
    inc     ebx
    jmp     .p2_row
.p2_row_done:
    lea     edx, [rbp + rbp*2]
    lea     rdi, [rel col_tr]
    mov     eax, dword [rsp + 24]
    mov     dword [rdi + rdx*4], eax
    mov     eax, dword [rsp + 28]
    mov     dword [rdi + rdx*4 + 4], eax
    mov     eax, dword [rsp + 32]
    mov     dword [rdi + rdx*4 + 8], eax
    inc     ebp
    jmp     .p2_col
.p2_done:

    ; ---------- 收集候选 ----------
    mov     dword [rel cand_n], 0
    xor     ebx, ebx
.cand_row:
    cmp     ebx, r13d
    jge     .cand_done
    xor     ebp, ebp
.cand_k:
    lea     edx, [rbx + rbx*2]
    lea     rdi, [rel row_tc]
    lea     ecx, [rdx + rbp]
    mov     r10d, dword [rdi + rcx*4]   ; 列 j
    lea     ecx, [r10 + r10*2]
    lea     rsi, [rel col_tr]
    mov     eax, dword [rsi + rcx*4]
    cmp     eax, ebx
    je      .cand_found
    mov     eax, dword [rsi + rcx*4 + 4]
    cmp     eax, ebx
    je      .cand_found
    mov     eax, dword [rsi + rcx*4 + 8]
    cmp     eax, ebx
    je      .cand_found
    jmp     .cand_next
.cand_found:
    mov     rax, [r12 + rbx*8]
    movsxd  r8, dword [rax + r10*4]
    mov     r9d, ebx
    call    insert_cand
.cand_next:
    inc     ebp
    cmp     ebp, 3
    jl      .cand_k
    inc     ebx
    jmp     .cand_row
.cand_done:

    mov     r14d, dword [rel cand_n]
    cmp     r14d, 3
    jl      .fallback
    mov     r15, 0x8000000000000000
    xor     ebx, ebx                ; a
.tri_a:
    cmp     ebx, r14d
    jge     .tri_done
    lea     ebp, [rbx + 1]          ; b
.tri_b:
    cmp     ebp, r14d
    jge     .tri_next_a
    lea     r11d, [rbp + 1]         ; c
.tri_c:
    cmp     r11d, r14d
    jge     .tri_next_b
    lea     rdi, [rel cand_r]
    mov     eax, dword [rdi + rbx*4]
    mov     r8d, dword [rdi + rbp*4]
    mov     r9d, dword [rdi + r11*4]
    cmp     eax, r8d
    je      .tri_skip
    cmp     eax, r9d
    je      .tri_skip
    cmp     r8d, r9d
    je      .tri_skip
    lea     rdi, [rel cand_c]
    mov     eax, dword [rdi + rbx*4]
    mov     r8d, dword [rdi + rbp*4]
    mov     r9d, dword [rdi + r11*4]
    cmp     eax, r8d
    je      .tri_skip
    cmp     eax, r9d
    je      .tri_skip
    cmp     r8d, r9d
    je      .tri_skip
    lea     rdi, [rel cand_val]
    mov     rax, qword [rdi + rbx*8]
    add     rax, qword [rdi + rbp*8]
    add     rax, qword [rdi + r11*8]
    cmp     rax, r15
    jle     .tri_skip
    mov     r15, rax
.tri_skip:
    inc     r11d
    jmp     .tri_c
.tri_next_b:
    inc     ebp
    jmp     .tri_b
.tri_next_a:
    inc     ebx
    jmp     .tri_a
.tri_done:
    mov     rax, r15
    jmp     .ret
.fallback:
    xor     eax, eax
.ret:
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 把 (r8=value, r9d=row, r10d=col) 插入按值降序的前 9 候选
insert_cand:
    mov     ecx, dword [rel cand_n]
    cmp     ecx, 9
    jl      .ic_room
    lea     rdi, [rel cand_val]
    cmp     r8, qword [rdi + 8*8]
    jle     .ic_ret
    mov     edx, 8
    jmp     .ic_shift
.ic_room:
    mov     edx, ecx
    inc     ecx
    mov     dword [rel cand_n], ecx
.ic_shift:
    lea     rdi, [rel cand_val]
    lea     rsi, [rel cand_r]
    lea     r11, [rel cand_c]
.ic_loop:
    test    edx, edx
    jz      .ic_place
    mov     rax, qword [rdi + rdx*8 - 8]
    cmp     rax, r8
    jge     .ic_place
    mov     qword [rdi + rdx*8], rax
    mov     eax, dword [rsi + rdx*4 - 4]
    mov     dword [rsi + rdx*4], eax
    mov     eax, dword [r11 + rdx*4 - 4]
    mov     dword [r11 + rdx*4], eax
    dec     edx
    jmp     .ic_loop
.ic_place:
    mov     qword [rdi + rdx*8], r8
    mov     dword [rsi + rdx*4], r9d
    mov     dword [r11 + rdx*4], r10d
.ic_ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
