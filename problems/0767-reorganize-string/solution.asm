; LeetCode 767. Reorganize String
; char* reorganizeString(char* s)
;
; 统计频次；若最大频次 > (n+1)/2 则不可能。否则按频次从大到小，
; 依次把字符填到 0,2,4,... 位置，越界后从 1 接着隔位填。

default rel
%define MAXN 512
%define MAXC 512

section .bss
align 4
g_cnt:  resd 26
g_ord:  resd 26
g_out:  resb MAXC

section .text
global reorganizeString
reorganizeString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    lea     rdi, [rel g_cnt]
    xor     eax, eax
    mov     ecx, 26
    rep     stosd

    xor     ebx, ebx                ; 长度
.clen:
    mov     al, [r12 + rbx]
    test    al, al
    jz      .len_done
    movzx   eax, al
    sub     eax, 'a'
    lea     rdi, [rel g_cnt]
    movsxd  rax, eax
    inc     dword [rdi + rax*4]
    inc     ebx
    jmp     .clen
.len_done:
    test    ebx, ebx
    jz      .empty

    lea     rsi, [rel g_cnt]
    xor     ecx, ecx
    xor     r13d, r13d              ; 最大频次
.max:
    cmp     ecx, 26
    jge     .maxdone
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    cmp     edx, r13d
    jle     .maxnext
    mov     r13d, edx
.maxnext:
    inc     ecx
    jmp     .max
.maxdone:

    mov     eax, ebx
    inc     eax
    shr     eax, 1
    cmp     r13d, eax
    jg      .empty

    ; 插入排序：按频次降序生成字母顺序
    lea     rsi, [rel g_cnt]
    lea     rdi, [rel g_ord]
    xor     ecx, ecx
.ini:
    cmp     ecx, 26
    jge     .sort
    lea     eax, [rcx]
    mov     [rdi + rcx*4], eax
    inc     ecx
    jmp     .ini
.sort:
    mov     ecx, 1
.si:
    cmp     ecx, 26
    jge     .fill
    movsxd  rax, ecx
    mov     r8d, [rdi + rax*4]
    movsxd  r8, r8d
    mov     r9d, [rsi + r8*4]
    mov     edx, ecx
.sj:
    test    edx, edx
    jle     .place
    movsxd  rax, edx
    mov     r10d, [rdi + rax*4 - 4]
    movsxd  r10, r10d
    mov     r11d, [rsi + r10*4]
    cmp     r11d, r9d
    jge     .place
    mov     eax, edx
    movsxd  rax, eax
    mov     [rdi + rax*4], r10d
    dec     edx
    jmp     .sj
.place:
    mov     eax, edx
    movsxd  rax, eax
    mov     [rdi + rax*4], r8d
    inc     ecx
    jmp     .si

.fill:
    lea     r8, [rel g_out]
    xor     r9d, r9d                ; 写位置
    xor     ecx, ecx                ; 遍历 26 个字母槽
.fl:
    cmp     ecx, 26
    jge     .fdone
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]      ; 字母
    mov     r10d, [rsi + rdx*4]     ; 该字母剩余次数
    movsxd  rdx, edx
.fcnt:
    test    r10d, r10d
    jz      .fnext
    cmp     r9d, ebx
    jl      .put
    mov     r9d, 1
.put:
    mov     eax, edx
    add     eax, 'a'
    movsxd  r11, r9d
    mov     [r8 + r11], al
    add     r9d, 2
    dec     r10d
    jmp     .fcnt
.fnext:
    inc     ecx
    jmp     .fl
.fdone:
    movsxd  rax, ebx
    mov     byte [r8 + rax], 0
    mov     rax, r8
    jmp     .ret

.empty:
    lea     r8, [rel g_out]
    mov     byte [r8], 0
    mov     rax, r8
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits