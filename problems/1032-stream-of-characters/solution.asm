; LeetCode 1032. Stream of Characters
; StreamChecker* streamCheckerCreate(char** words, int wordsSize)
; bool streamCheckerQuery(StreamChecker* obj, char letter)
; void streamCheckerFree(StreamChecker* obj)
;
; 把所有单词倒序插进一棵静态字典树；查询时从最近一个字符开始倒着走树，
; 沿途任何一次命中词尾就说明刚到的字符补全了某个单词。

extern malloc
extern free

%define NODE_SZ 104
%define MAX_NODE 40001
%define BUF_MSK 8191

section .bss
align 8
sc_nodes: resb NODE_SZ * MAX_NODE
align 4
sc_term:  resd MAX_NODE + 1
sc_ncnt:  resd 1
sc_len:   resd 1
sc_pos:   resd 1
sc_max:   resd 1
sc_buf:   resb BUF_MSK + 1

section .text
global streamCheckerCreate
streamCheckerCreate:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     dword [rel sc_ncnt], 2
    mov     dword [rel sc_len], 0
    mov     dword [rel sc_pos], 0
    mov     dword [rel sc_max], 0
    lea     rdi, [rel sc_nodes]
    xor     eax, eax
    mov     ecx, NODE_SZ * MAX_NODE
    rep stosb
    lea     rdi, [rel sc_term]
    mov     ecx, MAX_NODE + 1
    rep stosd

    xor     r13d, r13d
.wl:
    cmp     r13d, r12d
    jge     .wld
    mov     r14, [rbx + r13*8]
    xor     ecx, ecx
.ll:
    cmp     byte [r14 + rcx], 0
    je      .lld
    inc     ecx
    jmp     .ll
.lld:
    cmp     ecx, [rel sc_max]
    jle     .ml
    mov     [rel sc_max], ecx
.ml:
    mov     r15d, 1
    dec     ecx
.kl:
    test    ecx, ecx
    js      .kld
    movzx   edx, byte [r14 + rcx]
    sub     edx, 97
    mov     rax, r15
    dec     rax
    imul    rax, rax, NODE_SZ
    lea     r8, [rel sc_nodes]
    add     r8, rax
    mov     eax, [r8 + rdx*4]
    test    eax, eax
    jnz     .have
    mov     eax, [rel sc_ncnt]
    inc     dword [rel sc_ncnt]
    cmp     eax, MAX_NODE
    jge     .have
    mov     r9, rax
    dec     r9
    imul    r9, r9, NODE_SZ
    lea     r10, [rel sc_nodes]
    add     r10, r9
    xor     r11d, r11d
.clr:
    cmp     r11d, 26
    jge     .clrd
    mov     dword [r10 + r11*4], 0
    inc     r11d
    jmp     .clr
.clrd:
    lea     r11, [rel sc_term]
    mov     dword [r11 + rax*4], 0
    mov     [r8 + rdx*4], eax
.have:
    mov     r15d, eax
    dec     ecx
    jmp     .kl
.kld:
    lea     r11, [rel sc_term]
    mov     dword [r11 + r15*4], 1
    inc     r13d
    jmp     .wl
.wld:
    mov     edi, 8
    call    malloc wrt ..plt
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global streamCheckerQuery
streamCheckerQuery:
    mov     eax, [rel sc_pos]
    lea     r10, [rel sc_buf]
    mov     [r10 + rax], sil
    inc     eax
    and     eax, BUF_MSK
    mov     [rel sc_pos], eax
    mov     eax, [rel sc_len]
    inc     eax
    cmp     eax, [rel sc_max]
    jle     .ok
    mov     eax, [rel sc_max]
.ok:
    mov     [rel sc_len], eax

    mov     r8d, 1
    xor     ecx, ecx
.w:
    cmp     ecx, [rel sc_len]
    jge     .f
    mov     eax, [rel sc_pos]
    sub     eax, 1
    sub     eax, ecx
    and     eax, BUF_MSK
    lea     r10, [rel sc_buf]
    movzx   edx, byte [r10 + rax]
    sub     edx, 97
    js      .f
    cmp     edx, 25
    jg      .f
    mov     rax, r8
    dec     rax
    imul    rax, rax, NODE_SZ
    lea     r9, [rel sc_nodes]
    add     r9, rax
    mov     r8d, [r9 + rdx*4]
    test    r8d, r8d
    jz      .f
    lea     r9, [rel sc_term]
    mov     eax, [r9 + r8*4]
    test    eax, eax
    jnz     .t
    inc     ecx
    jmp     .w
.t:
    mov     eax, 1
    ret
.f:
    xor     eax, eax
    ret

global streamCheckerFree
streamCheckerFree:
    jmp     free wrt ..plt

section .note.GNU-stack noalloc noexec nowrite progbits