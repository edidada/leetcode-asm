; LeetCode 1363. Largest Multiple of Three
; char* largestMultipleOfThree(int* digits, int digitsSize)
;
; 统计 0-9 出现次数与数字和；按余数删掉最少的数字，再从 9 到 0 降序拼接。

section .bss
align 16
cnt63: resd 10
buf63: resb 10005
out63: resb 10005

section .text
global largestMultipleOfThree
largestMultipleOfThree:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi

    lea     rdi, [rel cnt63]
    xor     eax, eax
    mov     ecx, 10
    rep stosd

    xor     r13d, r13d                ; sum
    xor     r14d, r14d
.cn:
    cmp     r14d, r12d
    jge     .cnd
    movsxd  rax, dword [rbx + r14*4]
    lea     rsi, [rel cnt63]
    inc     dword [rsi + rax*4]
    add     r13d, eax
    inc     r14d
    jmp     .cn
.cnd:
    mov     eax, r13d
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    test    edx, edx
    jz      .build
    mov     r15d, edx                 ; 余数 r

    ; 先尝试删一个余数为 r 的数字（按 r, r+3, r+6 从小到大找最小的）
    mov     r8d, r15d
.f1:
    cmp     r8d, 9
    jg      .f1d
    lea     rsi, [rel cnt63]
    cmp     dword [rsi + r8*4], 0
    jg      .take1
    add     r8d, 3
    jmp     .f1
.take1:
    dec     dword [rsi + r8*4]
    jmp     .build
.f1d:
    ; 否则删两个余数为 3-r 的数字
    mov     r9d, 3
    sub     r9d, r15d
    mov     r10d, 2
.ff:
    cmp     r10d, 0
    jle     .build
    mov     r9d, 3
    sub     r9d, r15d
.ffi:
    cmp     r9d, 9
    jg      .build
    lea     rsi, [rel cnt63]
    cmp     dword [rsi + r9*4], 0
    jle     .ffn
    dec     dword [rsi + r9*4]
    dec     r10d
    jmp     .ff
.ffn:
    add     r9d, 3
    jmp     .ffi

.build:
    lea     rdi, [rel buf63]
    xor     r8d, r8d                  ; 长度
    mov     r9d, 9
.bd:
    test    r9d, r9d
    js      .bdd
    lea     rsi, [rel cnt63]
    mov     ecx, [rsi + r9*4]
.bi:
    test    ecx, ecx
    jle     .bin
    lea     eax, [r9 + 48]
    mov     [rdi + r8], al
    inc     r8d
    dec     ecx
    jmp     .bi
.bin:
    dec     r9d
    jmp     .bd
.bdd:
    ; 去掉前导 0
    xor     ecx, ecx
.st:
    cmp     ecx, r8d
    jge     .std
    cmp     byte [rdi + rcx], '0'
    jne     .std
    inc     ecx
    jmp     .st
.std:
    cmp     ecx, r8d
    jl      .copy
    ; 全为 0 或空
    cmp     r8d, 0
    je      .empty
    lea     rax, [rel out63]
    mov     byte [rax], '0'
    mov     byte [rax + 1], 0
    jmp     .ret
.empty:
    lea     rax, [rel out63]
    mov     byte [rax], 0
    jmp     .ret
.copy:
    lea     rax, [rel out63]
    xor     edx, edx
.cp:
    cmp     ecx, r8d
    jge     .cpd
    mov     sil, [rdi + rcx]
    mov     [rax + rdx], sil
    inc     ecx
    inc     edx
    jmp     .cp
.cpd:
    mov     byte [rax + rdx], 0
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits