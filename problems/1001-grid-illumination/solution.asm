; LeetCode 1001. Grid Illumination
; int* gridIllumination(int n, int** lamps, int lampsSize, int* lampsColSize,
;                       int** queries, int queriesSize, int* queriesColSize, int* returnSize)
;
; 用五个开放寻址哈希表分别记录每行、每列、两条对角线上的灯数，以及灯的位置集合。
; 查询时四个方向任一有灯则亮；随后关闭以该格为中心的 3x3 内的灯。

extern malloc

%define HCAP  262144
%define HMASK 262143
%define OFF   1000000000

section .rodata
ndr: db -1, -1, -1, 0, 0, 0, 1, 1, 1
ndc: db -1, 0, 1, -1, 0, 1, -1, 0, 1

section .bss
align 8
rowk:  resq HCAP
rowc:  resd HCAP
colk:  resq HCAP
colc:  resd HCAP
d1k:   resq HCAP
d1c:   resd HCAP
d2k:   resq HCAP
d2c:   resd HCAP
lampk: resq HCAP
lampc: resd HCAP

section .text
global gridIllumination
gridIllumination:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     r12d, edi
    mov     rbx, rsi
    mov     r13d, edx
    mov     r14, r8
    mov     r15d, r9d

    lea     rdi, [rel rowk]
    mov     rax, -1
    mov     ecx, HCAP
    rep stosq
    lea     rdi, [rel colk]
    mov     rax, -1
    mov     ecx, HCAP
    rep stosq
    lea     rdi, [rel d1k]
    mov     rax, -1
    mov     ecx, HCAP
    rep stosq
    lea     rdi, [rel d2k]
    mov     rax, -1
    mov     ecx, HCAP
    rep stosq
    lea     rdi, [rel lampk]
    mov     rax, -1
    mov     ecx, HCAP
    rep stosq

    mov     dword [rsp + 8], 0
.ll:
    mov     eax, [rsp + 8]
    cmp     eax, r13d
    jge     .lld
    movsxd  rax, eax
    mov     rsi, [rbx + rax*8]
    mov     r8d, [rsi]
    mov     r9d, [rsi + 4]
    mov     [rsp + 16], r8d
    mov     [rsp + 20], r9d
    mov     rdx, r8
    shl     rdx, 32
    mov     ecx, r9d
    or      rdx, rcx
    mov     [rsp + 24], rdx
    lea     rdi, [rel lampk]
    lea     rsi, [rel lampc]
    call    hm_get
    test    eax, eax
    jnz     .ln
    lea     rdi, [rel lampk]
    lea     rsi, [rel lampc]
    mov     rdx, [rsp + 24]
    call    hm_add
    lea     rdi, [rel rowk]
    lea     rsi, [rel rowc]
    movsxd  rdx, dword [rsp + 16]
    call    hm_add
    lea     rdi, [rel colk]
    lea     rsi, [rel colc]
    movsxd  rdx, dword [rsp + 20]
    call    hm_add
    movsxd  rdx, dword [rsp + 16]
    movsxd  rax, dword [rsp + 20]
    sub     rdx, rax
    add     rdx, OFF
    lea     rdi, [rel d1k]
    lea     rsi, [rel d1c]
    call    hm_add
    movsxd  rdx, dword [rsp + 16]
    movsxd  rax, dword [rsp + 20]
    add     rdx, rax
    lea     rdi, [rel d2k]
    lea     rsi, [rel d2c]
    call    hm_add
.ln:
    inc     dword [rsp + 8]
    jmp     .ll
.lld:
    movsxd  rdi, r15d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     [rsp], rax
    mov     dword [rsp + 8], 0
.ql:
    mov     eax, [rsp + 8]
    cmp     eax, r15d
    jge     .qld
    movsxd  rax, eax
    mov     rsi, [r14 + rax*8]
    mov     r8d, [rsi]
    mov     r9d, [rsi + 4]
    mov     [rsp + 16], r8d
    mov     [rsp + 20], r9d
    xor     ebp, ebp
    lea     rdi, [rel rowk]
    lea     rsi, [rel rowc]
    movsxd  rdx, dword [rsp + 16]
    call    hm_get
    or      ebp, eax
    lea     rdi, [rel colk]
    lea     rsi, [rel colc]
    movsxd  rdx, dword [rsp + 20]
    call    hm_get
    or      ebp, eax
    movsxd  rdx, dword [rsp + 16]
    movsxd  rax, dword [rsp + 20]
    sub     rdx, rax
    add     rdx, OFF
    lea     rdi, [rel d1k]
    lea     rsi, [rel d1c]
    call    hm_get
    or      ebp, eax
    movsxd  rdx, dword [rsp + 16]
    movsxd  rax, dword [rsp + 20]
    add     rdx, rax
    lea     rdi, [rel d2k]
    lea     rsi, [rel d2c]
    call    hm_get
    or      ebp, eax
    xor     eax, eax
    test    ebp, ebp
    setnz   al
    mov     ecx, [rsp + 8]
    movsxd  rcx, ecx
    mov     rdx, [rsp]
    mov     [rdx + rcx*4], eax
    mov     dword [rsp + 40], 0
.nl:
    cmp     dword [rsp + 40], 9
    jge     .nld
    movsxd  rax, dword [rsp + 40]
    lea     rdi, [rel ndr]
    movsx   edx, byte [rdi + rax]
    add     edx, [rsp + 16]
    lea     rdi, [rel ndc]
    movsx   esi, byte [rdi + rax]
    add     esi, [rsp + 20]
    test    edx, edx
    js      .nn
    cmp     edx, r12d
    jge     .nn
    test    esi, esi
    js      .nn
    cmp     esi, r12d
    jge     .nn
    mov     [rsp + 32], edx
    mov     [rsp + 36], esi
    mov     r10d, edx
    mov     r11d, esi
    mov     rdx, r10
    shl     rdx, 32
    mov     ecx, r11d
    or      rdx, rcx
    mov     [rsp + 24], rdx
    lea     rdi, [rel lampk]
    lea     rsi, [rel lampc]
    call    hm_get
    test    eax, eax
    jz      .nn
    lea     rdi, [rel lampk]
    lea     rsi, [rel lampc]
    mov     rdx, [rsp + 24]
    call    hm_del
    lea     rdi, [rel rowk]
    lea     rsi, [rel rowc]
    movsxd  rdx, dword [rsp + 32]
    call    hm_del
    lea     rdi, [rel colk]
    lea     rsi, [rel colc]
    movsxd  rdx, dword [rsp + 36]
    call    hm_del
    movsxd  rdx, dword [rsp + 32]
    movsxd  rax, dword [rsp + 36]
    sub     rdx, rax
    add     rdx, OFF
    lea     rdi, [rel d1k]
    lea     rsi, [rel d1c]
    call    hm_del
    movsxd  rdx, dword [rsp + 32]
    movsxd  rax, dword [rsp + 36]
    add     rdx, rax
    lea     rdi, [rel d2k]
    lea     rsi, [rel d2c]
    call    hm_del
.nn:
    inc     dword [rsp + 40]
    jmp     .nl
.nld:
    inc     dword [rsp + 8]
    jmp     .ql
.qld:
    mov     rax, [rsp + 120]
    mov     [rax], r15d
    mov     rax, [rsp]
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; hm_get(rdi=keytab, rsi=cnttab, rdx=key) -> eax
hm_get:
    mov     rax, rdx
    mov     rcx, 0x9E3779B97F4A7C15
    imul    rax, rcx
    shr     rax, 46
.l:
    mov     rcx, [rdi + rax*8]
    cmp     rcx, -1
    je      .z
    cmp     rcx, rdx
    je      .f
    inc     rax
    and     rax, HMASK
    jmp     .l
.f:
    mov     eax, [rsi + rax*4]
    ret
.z:
    xor     eax, eax
    ret

; hm_add(rdi=keytab, rsi=cnttab, rdx=key)
hm_add:
    mov     rax, rdx
    mov     rcx, 0x9E3779B97F4A7C15
    imul    rax, rcx
    shr     rax, 46
.l:
    mov     rcx, [rdi + rax*8]
    cmp     rcx, -1
    je      .n
    cmp     rcx, rdx
    je      .h
    inc     rax
    and     rax, HMASK
    jmp     .l
.n:
    mov     [rdi + rax*8], rdx
    mov     dword [rsi + rax*4], 1
    ret
.h:
    inc     dword [rsi + rax*4]
    ret

; hm_del(rdi=keytab, rsi=cnttab, rdx=key)
hm_del:
    mov     rax, rdx
    mov     rcx, 0x9E3779B97F4A7C15
    imul    rax, rcx
    shr     rax, 46
.l:
    mov     rcx, [rdi + rax*8]
    cmp     rcx, -1
    je      .z
    cmp     rcx, rdx
    je      .d
    inc     rax
    and     rax, HMASK
    jmp     .l
.d:
    dec     dword [rsi + rax*4]
.z:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits