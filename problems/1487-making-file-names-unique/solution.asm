; LeetCode 1487. Making File Names Unique
; char** getFolderNames(char** names, int namesSize, int* returnSize)
;
; 开放寻址哈希表存"已占用的名字"及其下一个可用后缀 k；
; 冲突时尝试 name(k)，仍冲突就 k+1。

section .bss
keys87:  resq 262144
vals87:  resd 262144
res87:   resq 50005
arena87: resb 3000000
dig87:   resb 16

section .text

; rdi = 字符串 -> rax = 槽位（找到或空槽），rdx = 1 表示已存在
lookup87:
    mov     r8, rdi
    mov     rax, 5381
    mov     rsi, rdi
.h:
    movzx   ecx, byte [rsi]
    test    ecx, ecx
    jz      .hd
    imul    rax, rax, 33
    add     rax, rcx
    inc     rsi
    jmp     .h
.hd:
    and     rax, 262143
    lea     r10, [rel keys87]
.lp:
    mov     rdx, [r10 + rax*8]
    test    rdx, rdx
    jz      .nf
    mov     rsi, rdx
    mov     rdi, r8
    xor     ecx, ecx
.cm:
    mov     r9b, [rsi + rcx]
    cmp     r9b, [rdi + rcx]
    jne     .nx
    test    r9b, r9b
    jz      .fd
    inc     rcx
    jmp     .cm
.nx:
    inc     rax
    and     rax, 262143
    jmp     .lp
.fd:
    mov     edx, 1
    ret
.nf:
    xor     edx, edx
    ret

global getFolderNames
getFolderNames:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64

    mov     rbx, rdi
    mov     r12d, esi
    mov     [rsp], rdx
    lea     rdi, [rel keys87]
    xor     eax, eax
    mov     ecx, 262144
    rep stosq
    lea     rdi, [rel vals87]
    mov     ecx, 262144
    rep stosd
    lea     r13, [rel res87]
    lea     r14, [rel arena87]
    lea     r15, [rel keys87]
    mov     dword [rsp+8], 0
.l:
    mov     eax, [rsp+8]
    cmp     eax, r12d
    jge     .ld
    movsxd  rax, eax
    mov     rdi, [rbx + rax*8]
    mov     [rsp+16], rdi
    call    lookup87
    test    rdx, rdx
    jnz     .dup
    mov     rdi, [rsp+16]
    mov     [r15 + rax*8], rdi
    lea     r10, [rel vals87]
    mov     dword [r10 + rax*4], 1
    mov     eax, [rsp+8]
    movsxd  rax, eax
    mov     rdx, [rsp+16]
    mov     [r13 + rax*8], rdx
    jmp     .nx
.dup:
    mov     [rsp+24], rax
.try:
    lea     r10, [rel vals87]
    mov     rdx, [rsp+24]
    mov     ecx, [r10 + rdx*4]       ; k
    mov     [rsp+40], ecx
    mov     [rsp+32], r14            ; 候选串起点
    mov     rdi, [rsp+16]
    mov     rsi, r14
.cp:
    mov     al, [rdi]
    mov     [rsi], al
    test    al, al
    jz      .cpd
    inc     rdi
    inc     rsi
    jmp     .cp
.cpd:
    mov     byte [rsi], '('
    inc     rsi
    mov     eax, ecx
    xor     r11d, r11d
    lea     r10, [rel dig87]
.dv:
    xor     edx, edx
    mov     r9d, 10
    div     r9d
    add     dl, '0'
    movsxd  rcx, r11d
    mov     [r10 + rcx], dl
    inc     r11d
    test    eax, eax
    jnz     .dv
.cp2:
    dec     r11d
    movsxd  rcx, r11d
    mov     dl, [r10 + rcx]
    mov     [rsi], dl
    inc     rsi
    test    r11d, r11d
    jnz     .cp2
    mov     byte [rsi], ')'
    inc     rsi
    mov     byte [rsi], 0
    lea     r14, [rsi + 1]
    mov     rdi, [rsp+32]
    call    lookup87
    test    rdx, rdx
    jz      .take
    mov     ecx, [rsp+40]
    inc     ecx
    mov     rdx, [rsp+24]
    lea     r10, [rel vals87]
    mov     [r10 + rdx*4], ecx
    jmp     .try
.take:
    mov     rdi, [rsp+32]
    mov     [r15 + rax*8], rdi
    lea     r10, [rel vals87]
    mov     dword [r10 + rax*4], 1
    mov     rdx, [rsp+24]
    mov     ecx, [rsp+40]
    inc     ecx
    mov     [r10 + rdx*4], ecx
    mov     eax, [rsp+8]
    movsxd  rax, eax
    mov     rdx, [rsp+32]
    mov     [r13 + rax*8], rdx
.nx:
    inc     dword [rsp+8]
    jmp     .l
.ld:
    mov     rax, [rsp]
    mov     [rax], r12d
    mov     rax, r13
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
