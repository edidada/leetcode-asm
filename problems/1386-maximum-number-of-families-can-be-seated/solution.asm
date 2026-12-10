; LeetCode 1386. Maximum Number of Families That Can Be Seated
; int maxNumberOfFamilies(int n, int** reservedSeats, int reservedSeatsSize,
;                         int* reservedSeatsColSize)
;
; 只有被预定的行需要单独处理。用哈希表把行号映射到 10 位座位掩码，
; 其余行都能坐满 2 个家庭。

section .bss
align 16
hk86:  resd 32768
hv86:  resd 32768
hu86:  resd 32768

section .text
global maxNumberOfFamilies
maxNumberOfFamilies:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     [rsp], edi                ; n
    mov     rbx, rsi                  ; reservedSeats
    mov     r12d, edx                 ; size

    lea     rdi, [rel hu86]
    mov     ecx, 32768
    xor     eax, eax
    rep stosd

    xor     r13d, r13d                ; 不同行数量
    xor     r14d, r14d
.l:
    cmp     r14d, r12d
    jge     .ld
    mov     rax, [rbx + r14*8]
    mov     ecx, [rax]                ; row
    mov     edx, [rax + 4]            ; seat
    dec     edx                       ; 0..9
    mov     eax, ecx
    mov     r8d, 0x9E3779B1
    imul    eax, r8d
    shr     eax, 17
    and     eax, 32767
    lea     rsi, [rel hu86]
    lea     rdi, [rel hk86]
.pb:
    cmp     dword [rsi + rax*4], 0
    je      .new
    cmp     [rdi + rax*4], ecx
    je      .found
    inc     eax
    and     eax, 32767
    jmp     .pb
.new:
    mov     dword [rsi + rax*4], 1
    mov     [rdi + rax*4], ecx
    lea     r9, [rel hv86]
    mov     dword [r9 + rax*4], 0
    inc     r13d
.found:
    mov     r8d, 1
    mov     ecx, edx
    shl     r8d, cl
    lea     rsi, [rel hv86]
    or      [rsi + rax*4], r8d
    inc     r14d
    jmp     .l
.ld:
    ; 未被预定的行，每行 2 个家庭
    mov     eax, [rsp]
    sub     eax, r13d
    add     eax, eax
    mov     [rsp+8], eax              ; 答案

    xor     r14d, r14d
.ag:
    cmp     r14d, 32768
    jge     .agd
    lea     rsi, [rel hu86]
    cmp     dword [rsi + r14*4], 0
    je      .agn
    lea     rsi, [rel hv86]
    mov     ecx, [rsi + r14*4]
    test    ecx, 0x1E
    jnz     .nl
    test    ecx, 0x1E0
    jnz     .one
    add     dword [rsp+8], 2
    jmp     .agn
.nl:
    test    ecx, 0x78
    jz      .one
    test    ecx, 0x1E0
    jnz     .agn
.one:
    inc     dword [rsp+8]
.agn:
    inc     r14d
    jmp     .ag
.agd:
    mov     eax, [rsp+8]
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
