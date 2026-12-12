; LeetCode 899. Orderly Queue
; char* orderlyQueue(char* s, int k)
;
; k == 1 时只能整体轮转：取字典序最小的轮转；
; k >= 2 时等价于任意重排：直接升序排序。

extern qsort

%define MAXL 100000

section .bss
buf: resb MAXL

section .text
cmp_char:
    movzx   eax, byte [rdi]
    movzx   edx, byte [rsi]
    sub     eax, edx
    ret

global orderlyQueue
orderlyQueue:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi

    ; 求长度
    xor     ecx, ecx
.len:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .lend
    inc     ecx
    jmp     .len
.lend:
    mov     r13d, ecx

    cmp     r12d, 1
    jg      .sortall

    ; k == 1：最小轮转
    xor     r14d, r14d         ; best start
    mov     ebp, 1
.rot:
    cmp     ebp, r13d
    jge     .rotend
    xor     ecx, ecx
.cmp:
    cmp     ecx, r13d
    jge     .rotn              ; 完全相同，保留原 best
    mov     eax, ebp
    add     eax, ecx
    cmp     eax, r13d
    jl      .n1
    sub     eax, r13d
.n1:
    movsxd  rax, eax
    movzx   edx, byte [rbx + rax]
    mov     eax, r14d
    add     eax, ecx
    cmp     eax, r13d
    jl      .n2
    sub     eax, r13d
.n2:
    movsxd  rax, eax
    movzx   eax, byte [rbx + rax]
    cmp     edx, eax
    jl      .better
    jg      .rotn
    inc     ecx
    jmp     .cmp
.better:
    mov     r14d, ebp
.rotn:
    inc     ebp
    jmp     .rot
.rotend:
    ; 复制轮转到 buf
    lea     rdi, [rel buf]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cpd
    mov     eax, r14d
    add     eax, ecx
    cmp     eax, r13d
    jl      .n3
    sub     eax, r13d
.n3:
    movsxd  rax, eax
    movzx   edx, byte [rbx + rax]
    mov     [rdi + rcx], dl
    inc     ecx
    jmp     .cp
.cpd:
    movsxd  rax, r13d
    mov     byte [rdi + rax], 0
    lea     rax, [rel buf]
    jmp     .out

.sortall:
    mov     rdi, rbx
    movsxd  rsi, r13d
    mov     edx, 1
    lea     rcx, [rel cmp_char]
    call    qsort wrt ..plt
    mov     rax, rbx
.out:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits