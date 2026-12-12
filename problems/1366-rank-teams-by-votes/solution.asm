; LeetCode 1366. Rank Teams by Votes
; char* rankTeams(char** votes, int votesSize)
;
; 每个队按每个名次的票数组成向量，字典序比较，完全相同则字母小的在前。

section .bss
align 16
cnt66:  resd 676
used66: resb 32
out66:  resb 32

section .text
global rankTeams
rankTeams:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    mov     rax, [rbx]
    xor     r13d, r13d
.sl:
    cmp     byte [rax + r13], 0
    je      .sld
    inc     r13d
    jmp     .sl
.sld:
    ; r13d = 队伍数（也是每个 vote 的长度）

    lea     rdi, [rel cnt66]
    mov     ecx, 676
    xor     eax, eax
    rep stosd
    lea     rdi, [rel used66]
    mov     ecx, 32
    xor     eax, eax
    rep stosd

    xor     r14d, r14d                ; vote 下标
.vl:
    cmp     r14d, r12d
    jge     .vld
    mov     rax, [rbx + r14*8]
    xor     r15d, r15d                ; 名次
.ch:
    cmp     r15d, r13d
    jge     .chd
    movzx   ecx, byte [rax + r15]
    sub     ecx, 'A'
    imul    ecx, ecx, 26
    add     ecx, r15d
    lea     rsi, [rel cnt66]
    inc     dword [rsi + rcx*4]
    inc     r15d
    jmp     .ch
.chd:
    inc     r14d
    jmp     .vl
.vld:
    ; 选择排序
    lea     r15, [rel out66]
    xor     r14d, r14d                ; 已排好的个数
.sl2:
    cmp     r14d, r13d
    jge     .sl2d
    mov     r8d, -1                   ; 最佳队伍
    xor     r9d, r9d
.can:
    cmp     r9d, 26
    jge     .cand
    lea     rsi, [rel used66]
    cmp     byte [rsi + r9], 0
    jne     .cann
    cmp     r8d, -1
    je      .take
    ; 比较 r9 与 r8
    xor     ecx, ecx
.cmp:
    cmp     ecx, r13d
    jge     .tie
    mov     eax, r9d
    imul    eax, eax, 26
    add     eax, ecx
    lea     rsi, [rel cnt66]
    mov     edx, [rsi + rax*4]
    mov     eax, r8d
    imul    eax, eax, 26
    add     eax, ecx
    cmp     edx, [rsi + rax*4]
    jg      .take
    jl      .cann
    inc     ecx
    jmp     .cmp
.tie:
    cmp     r9d, r8d
    jl      .take
    jmp     .cann
.take:
    mov     r8d, r9d
.cann:
    inc     r9d
    jmp     .can
.cand:
    lea     rsi, [rel used66]
    movsxd  rax, r8d
    mov     byte [rsi + rax], 1
    lea     ecx, [r8 + 'A']
    mov     [r15 + r14], cl
    inc     r14d
    jmp     .sl2
.sl2d:
    movsxd  rax, r13d
    mov     byte [r15 + rax], 0
    mov     rax, r15
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits