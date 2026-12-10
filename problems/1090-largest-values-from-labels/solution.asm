; LeetCode 1090. Largest Values From Labels
; int largestValsFromLabels(int* values, int valuesSize, int* labels,
;                           int labelsSize, int numWanted, int useLimit)
;
; 按数值从大到小贪心：能拿就拿，只要该标签还没超过 useLimit，且总数没到 numWanted。
; 值域只有 0..20000，用桶 + 链表把下标按值分好组，避免 O(n log n) 排序。

section .bss
align 4
lv_head: resd 20001
lv_next: resd 20004
lv_used: resd 20001

section .text
global largestValsFromLabels
largestValsFromLabels:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     [rsp + 0], ecx
    mov     [rsp + 8], r8d
    mov     [rsp + 16], r9d

    lea     rdi, [rel lv_head]
    mov     eax, -1
    mov     ecx, 20001
    rep stosd
    lea     rdi, [rel lv_used]
    xor     eax, eax
    mov     ecx, 20001
    rep stosd

    lea     r14, [rel lv_head]
    lea     r15, [rel lv_next]
    lea     rsi, [rel lv_used]
    xor     ecx, ecx
.bk:
    cmp     ecx, r12d
    jge     .bkd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    movsxd  rdx, edx
    mov     eax, [r14 + rdx*4]
    mov     [r15 + rcx*4], eax
    mov     [r14 + rdx*4], ecx
    inc     ecx
    jmp     .bk
.bkd:
    xor     ebp, ebp
    xor     r10d, r10d
    mov     r11d, 20000
.f:
    test    r11d, r11d
    js      .fd
    cmp     r10d, [rsp + 8]
    jge     .fd
    movsxd  rax, r11d
    mov     ecx, [r14 + rax*4]
.it:
    cmp     ecx, -1
    je      .itd
    cmp     r10d, [rsp + 8]
    jge     .fd
    movsxd  rax, ecx
    mov     edx, [r13 + rax*4]
    movsxd  rdx, edx
    mov     r8d, [rsp + 16]
    cmp     [rsi + rdx*4], r8d
    jge     .sk
    inc     dword [rsi + rdx*4]
    add     ebp, [rbx + rax*4]
    inc     r10d
.sk:
    movsxd  rax, ecx
    mov     ecx, [r15 + rax*4]
    jmp     .it
.itd:
    dec     r11d
    jmp     .f
.fd:
    mov     eax, ebp
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits