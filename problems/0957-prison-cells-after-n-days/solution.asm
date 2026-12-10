; LeetCode 957. Prison Cells After N Days
; int* prisonAfterNDays(int* cells, int cellsSize, int n, int* returnSize)
;
; 8 格压成 8 位状态，记录每个状态首次出现的步数；发现重复即得周期，
; 剩余步数取模后继续推进（n 可达 1e9）。

section .bss
align 4
cur:   resd 8
nxt:   resd 8
first: resd 256

section .text
global prisonAfterNDays
prisonAfterNDays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx          ; n
    mov     r14, rcx           ; returnSize

    lea     rdi, [rel cur]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    lea     rdi, [rel first]
    mov     eax, -1
    mov     ecx, 256
.z:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .z

    call    .encode
    movsxd  rcx, eax
    lea     rdi, [rel first]
    mov     dword [rdi + rcx*4], 0

    xor     r15d, r15d         ; 已走步数
    xor     ebp, ebp
.loop:
    cmp     r15d, r13d
    jge     .out
    call    .advance           ; eax = 新状态编码
    inc     r15d
    movsxd  rcx, eax
    lea     rdi, [rel first]
    mov     edx, [rdi + rcx*4]
    test    edx, edx
    js      .fresh
    ; 周期 = step - first
    mov     r8d, r15d
    sub     r8d, edx
    mov     eax, r13d
    sub     eax, r15d
    xor     edx, edx
    mov     ecx, r8d
    div     ecx
    mov     ebp, edx
.tail:
    test    ebp, ebp
    jz      .out
    call    .advance
    dec     ebp
    jmp     .tail
.fresh:
    mov     [rdi + rcx*4], r15d
    jmp     .loop

.out:
    mov     dword [r14], 8
    lea     rax, [rel cur]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 计算 nxt = f(cur)，再把 cur <- nxt；返回新 cur 的 8 位编码（eax）
.encode:
    lea     rdi, [rel nxt]
    xor     eax, eax
    xor     ecx, ecx
.enc:
    cmp     ecx, 8
    jge     .encd
    movsxd  rdx, ecx
    mov     edx, [rdi + rdx*4]
    test    edx, edx
    jz      .encn
    mov     edx, 1
    shl     edx, cl
    or      eax, edx
.encn:
    inc     ecx
    jmp     .enc
.encd:
    ret

.advance:
    lea     rdi, [rel nxt]
    mov     dword [rdi], 0
    mov     dword [rdi + 28], 0
    mov     ecx, 1
.mid:
    cmp     ecx, 7
    jge     .midd
    mov     eax, ecx
    dec     eax
    movsxd  rax, eax
    lea     rsi, [rel cur]
    mov     edx, [rsi + rax*4]
    mov     eax, ecx
    inc     eax
    movsxd  rax, eax
    xor     edx, [rsi + rax*4]
    xor     edx, 1
    movsxd  rax, ecx
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .mid
.midd:
    xor     ecx, ecx
.mv:
    cmp     ecx, 8
    jge     .mvd
    movsxd  rax, ecx
    lea     rsi, [rel nxt]
    mov     edx, [rsi + rax*4]
    lea     rsi, [rel cur]
    mov     [rsi + rax*4], edx
    inc     ecx
    jmp     .mv
.mvd:
    jmp     .encode

section .note.GNU-stack noalloc noexec nowrite progbits