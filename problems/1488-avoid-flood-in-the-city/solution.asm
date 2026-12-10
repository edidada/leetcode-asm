; LeetCode 1488. Avoid Flood in The City
; int* avoidFlood(int* rains, int rainsSize, int* returnSize)
;
; 并查集记录"下一个可用的晴天"，哈希表记录每个湖上次下雨的日子。

section .bss
parent88: resd 100010
ans88:    resd 100010
hk88:     resd 131072
hv88:     resd 131072

section .text
; edi = 位置 -> eax = 下一个可用位置
find88:
    lea     r11, [rel parent88]
    mov     eax, edi
.l:
    movsxd  rdx, eax
    mov     ecx, [r11 + rdx*4]
    cmp     ecx, eax
    je      .d
    movsxd  r8, ecx
    mov     r9d, [r11 + r8*4]
    mov     [r11 + rdx*4], r9d
    mov     eax, r9d
    jmp     .l
.d:
    ret

global avoidFlood
avoidFlood:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rsp], rdx
    lea     r14, [rel parent88]
    lea     r15, [rel ans88]

    lea     rdi, [rel hk88]
    xor     eax, eax
    mov     ecx, 131072
    rep stosd
    lea     rdi, [rel hv88]
    mov     ecx, 131072
    rep stosd

    xor     ecx, ecx
.ini:
    cmp     ecx, r12d
    jge     .inid
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    test    edx, edx
    jnz     .rain
    mov     [r14 + rax*4], ecx
    mov     dword [r15 + rax*4], 1
    jmp     .inin
.rain:
    lea     esi, [ecx+1]
    mov     [r14 + rax*4], esi
    mov     dword [r15 + rax*4], -1
.inin:
    inc     ecx
    jmp     .ini
.inid:
    movsxd  rax, r12d
    mov     [r14 + rax*4], r12d

    lea     r10, [rel hk88]
    lea     r13, [rel hv88]
    mov     dword [rsp+8], 0
.dl:
    mov     ecx, [rsp+8]
    cmp     ecx, r12d
    jge     .dld
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    test    edx, edx
    jz      .nx
    mov     [rsp+16], edx            ; x
    mov     eax, edx
    imul    eax, eax, -1640531527
    shr     eax, 3
    and     eax, 131071
.hl:
    movsxd  rsi, eax
    mov     edi, [r10 + rsi*4]
    test    edi, edi
    jz      .hnew
    cmp     edi, [rsp+16]
    je      .hfound
    inc     eax
    and     eax, 131071
    jmp     .hl
.hnew:
    mov     edx, [rsp+16]
    mov     [r10 + rsi*4], edx
    mov     ecx, [rsp+8]
    mov     [r13 + rsi*4], ecx
    jmp     .nx
.hfound:
    mov     [rsp+32], rsi
    mov     edi, [r13 + rsi*4]
    inc     edi
    call    find88
    mov     ecx, [rsp+8]
    cmp     eax, ecx
    jge     .fail
    mov     [rsp+24], rax
    movsxd  rdx, eax
    mov     esi, [rsp+16]
    mov     [r15 + rdx*4], esi
    mov     edi, eax
    inc     edi
    call    find88
    mov     rdx, [rsp+24]
    mov     [r14 + rdx*4], eax
    mov     rsi, [rsp+32]
    mov     ecx, [rsp+8]
    mov     [r13 + rsi*4], ecx
.nx:
    inc     dword [rsp+8]
    jmp     .dl
.dld:
    mov     rax, [rsp]
    mov     [rax], r12d
    mov     rax, r15
    jmp     .ret
.fail:
    mov     rax, [rsp]
    mov     dword [rax], 0
    mov     rax, r15
.ret:
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
