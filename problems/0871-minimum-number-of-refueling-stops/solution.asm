; 871. Minimum Number of Refueling Stops
; int minRefuelStops(int target, int startFuel, int **stations, int stationsSize, int *col)
; 按位置排序后贪心：把已能到达的加油站油量压入大根堆，油不够就弹最大者加一次油。
default rel
section .bss
align 32
sp871: resd 512
sf871: resd 512
hp871: resd 512
section .text
global minRefuelStops
minRefuelStops:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    movsxd  r15, esi
    mov     r13, rdx
    mov     r14d, ecx
    lea     rdi, [rel sp871]
    lea     rsi, [rel sf871]
    xor     ecx, ecx
.cp:
    cmp     ecx, r14d
    jge     .cpe
    movsxd  rax, ecx
    mov     rdx, [r13 + rax*8]
    mov     r8d, [rdx]
    mov     r9d, [rdx + 4]
    mov     [rdi + rax*4], r8d
    mov     [rsi + rax*4], r9d
    inc     ecx
    jmp     .cp
.cpe:
    mov     ecx, 1
.si:
    cmp     ecx, r14d
    jge     .sie
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     r8d, [rsi + rax*4]
    mov     r9d, ecx
.sj:
    test    r9d, r9d
    jz      .sjd
    movsxd  r10, r9d
    dec     r10
    mov     eax, [rdi + r10*4]
    cmp     eax, edx
    jle     .sjd
    mov     [rdi + r10*4 + 4], eax
    mov     eax, [rsi + r10*4]
    mov     [rsi + r10*4 + 4], eax
    dec     r9d
    jmp     .sj
.sjd:
    movsxd  r10, r9d
    mov     [rdi + r10*4], edx
    mov     [rsi + r10*4], r8d
    inc     ecx
    jmp     .si
.sie:
    lea     r9, [rel hp871]
    xor     r8d, r8d
    xor     ebx, ebx
    xor     ebp, ebp
.gl:
    cmp     r15, r12
    jge     .done
.pl:
    cmp     ebx, r14d
    jge     .pld
    movsxd  rax, ebx
    movsxd  rcx, dword [rdi + rax*4]
    cmp     rcx, r15
    jg      .pld
    movsxd  rcx, dword [rsi + rax*4]
    mov     edx, r8d
.pu:
    test    edx, edx
    jz      .pup
    mov     r10d, edx
    dec     r10d
    shr     r10d, 1
    movsxd  r11, r10d
    mov     eax, [r9 + r11*4]
    cmp     eax, ecx
    jge     .pup
    movsxd  r11, edx
    mov     [r9 + r11*4], eax
    mov     edx, r10d
    jmp     .pu
.pup:
    movsxd  r11, edx
    mov     [r9 + r11*4], ecx
    inc     r8d
    inc     ebx
    jmp     .pl
.pld:
    test    r8d, r8d
    jz      .fail
    mov     eax, [r9]
    movsxd  rcx, eax
    add     r15, rcx
    inc     ebp
    dec     r8d
    test    r8d, r8d
    jz      .gl
    movsxd  r11, r8d
    mov     edx, [r9 + r11*4]
    xor     r10d, r10d
.pd:
    mov     eax, r10d
    lea     eax, [rax + rax + 1]
    cmp     eax, r8d
    jge     .pdd
    movsxd  r11, eax
    mov     ecx, [r9 + r11*4]
    cmp     ecx, [r9 + r11*4 + 4]
    jge     .pc
    inc     eax
    movsxd  r11, eax
    mov     ecx, [r9 + r11*4]
.pc:
    cmp     edx, ecx
    jge     .pdd
    movsxd  r13, r10d
    mov     [r9 + r13*4], ecx
    mov     r10d, eax
    jmp     .pd
.pdd:
    movsxd  r13, r10d
    mov     [r9 + r13*4], edx
    jmp     .gl
.fail:
    mov     ebp, -1
.done:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits