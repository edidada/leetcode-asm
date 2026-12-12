; LeetCode 1320. Minimum Distance to Type a Word Using Two Fingers
; int minimumDistance(char* word)
;
; dp[c]：打完当前字符后，一只手指停在当前字符上，另一只手指停在 c（26 表示还没用过）。
; 每次转移有两种选择：用同一只手指继续、或换另一只手指去按。

section .rodata
rowt: dd 0,0,0,0,0,0,1,1,1,1,1,1,2,2,2,2,2,2,3,3,3,3,3,3,4,4,0
colt: dd 0,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5,0,1,0

section .bss
align 16
dA20: resd 27
dB20: resd 27

%define INF 100000000

; eax = a, edx = b  =>  esi = 距离（有 26 时为 0）
%macro DIST 0
    cmp     eax, 26
    je      %%z
    cmp     edx, 26
    je      %%z
    lea     rdi, [rel rowt]
    mov     r8d, [rdi + rax*4]
    mov     r9d, [rdi + rdx*4]
    sub     r8d, r9d
    jge     %%r
    neg     r8d
%%r:
    lea     rdi, [rel colt]
    mov     r9d, [rdi + rax*4]
    mov     r10d, [rdi + rdx*4]
    sub     r9d, r10d
    jge     %%c
    neg     r9d
%%c:
    lea     esi, [r8d + r9d]
    jmp     %%e
%%z:
    xor     esi, esi
%%e:
%endmacro

section .text
global minimumDistance
minimumDistance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    xor     r12d, r12d
.len:
    cmp     byte [rbx + r12], 0
    je      .go
    inc     r12d
    jmp     .len
.go:
    cmp     r12d, 1
    jg      .init
    xor     eax, eax
    jmp     .ret

.init:
    lea     rdi, [rel dA20]
    mov     ecx, 27
    mov     eax, INF
    rep stosd
    mov     dword [rel dA20 + 104], 0

    mov     r13d, 1
.loop:
    cmp     r13d, r12d
    jge     .fin
    movzx   r14d, byte [rbx + r13 - 1]
    sub     r14d, 'A'
    movzx   r15d, byte [rbx + r13]
    sub     r15d, 'A'

    lea     rdi, [rel dB20]
    mov     ecx, 27
    mov     eax, INF
    rep stosd

    mov     eax, r14d
    mov     edx, r15d
    DIST
    mov     [rsp], esi                ; d1

    xor     ecx, ecx
.cl:
    cmp     ecx, 27
    jge     .cln
    lea     rdi, [rel dA20]
    mov     r8d, [rdi + rcx*4]
    cmp     r8d, INF
    jge     .cln2
    mov     [rsp+8], r8d              ; v
    ; 同一只手指继续
    mov     edx, r8d
    add     edx, [rsp]
    lea     rdi, [rel dB20]
    cmp     edx, [rdi + rcx*4]
    jge     .sf
    mov     [rdi + rcx*4], edx
.sf:
    ; 另一只手指（停在 c）去按当前字符
    mov     eax, ecx
    mov     edx, r15d
    DIST
    add     esi, [rsp+8]
    lea     rdi, [rel dB20]
    movsxd  rdx, r14d
    cmp     esi, [rdi + rdx*4]
    jge     .cln2
    mov     [rdi + rdx*4], esi
.cln2:
    inc     ecx
    jmp     .cl
.cln:
    lea     rsi, [rel dB20]
    lea     rdi, [rel dA20]
    mov     ecx, 27
    rep movsd
    inc     r13d
    jmp     .loop

.fin:
    lea     rdi, [rel dA20]
    mov     eax, [rdi]
    mov     ecx, 1
.mn:
    cmp     ecx, 27
    jge     .ret
    mov     edx, [rdi + rcx*4]
    cmp     edx, eax
    jge     .mnn
    mov     eax, edx
.mnn:
    inc     ecx
    jmp     .mn
.ret:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits