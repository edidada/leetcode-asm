; LeetCode 967. Numbers With Same Consecutive Differences
; int* numsSameConsecDiff(int n, int k, int* returnSize)
;
; BFS 逐位扩展：每一位在末位数字 ±k 上生成新数字（k = 0 时只加一次）。

%define MAXC 8192

section .bss
align 4
cur: resd MAXC
nxt: resd MAXC

section .text
global numsSameConsecDiff
numsSameConsecDiff:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi          ; n
    mov     r13d, esi          ; k
    mov     r14, rdx           ; returnSize
    lea     rbx, [rel cur]
    lea     rbp, [rel nxt]
    xor     r15d, r15d         ; 当前个数
    mov     ecx, 1
.seed:
    cmp     ecx, 10
    jge     .seedd
    movsxd  rax, r15d
    mov     [rbx + rax*4], ecx
    inc     r15d
    inc     ecx
    jmp     .seed
.seedd:
    mov     r8d, 1             ; 当前位数
.level:
    cmp     r8d, r12d
    jge     .leveld
    xor     r9d, r9d           ; 新个数
    xor     ecx, ecx           ; 下标
.expand:
    cmp     ecx, r15d
    jge     .expd
    movsxd  rax, ecx
    mov     r11d, [rbx + rax*4]    ; 当前数字 v
    mov     eax, r11d
    xor     edx, edx
    mov     r10d, 10
    div     r10d                   ; eax = 商, edx = 末位
    mov     r10d, edx              ; 末位
    ; 先放较小的：末位 - k
    cmp     r13d, 0
    je      .plus
    mov     edx, r10d
    sub     edx, r13d
    js      .plus
    mov     eax, r11d
    imul    eax, eax, 10
    add     eax, edx
    movsxd  rdx, r9d
    mov     [rbp + rdx*4], eax
    inc     r9d
.plus:
    mov     edx, r10d
    add     edx, r13d
    cmp     edx, 9
    jg      .expn
    mov     eax, r11d
    imul    eax, eax, 10
    add     eax, edx
    movsxd  rdx, r9d
    mov     [rbp + rdx*4], eax
    inc     r9d
.expn:
    inc     ecx
    jmp     .expand
.expd:
    ; nxt -> cur
    xor     ecx, ecx
.mv:
    cmp     ecx, r9d
    jge     .mvd
    movsxd  rax, ecx
    mov     edx, [rbp + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .mv
.mvd:
    mov     r15d, r9d
    inc     r8d
    jmp     .level
.leveld:
    mov     [r14], r15d
    mov     rax, rbx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits