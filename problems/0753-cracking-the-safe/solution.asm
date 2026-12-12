; LeetCode 753. Cracking the Safe
; char* crackSafe(int n, int k)
;
; 结点 = n-1 位数字（共 k^(n-1) 个），边 = 追加一位得到的 n 位窗口（共 k^n 条）。
; 迭代 Hierholzer 走欧拉回路，回溯时记录入口数字，最后反转并前补 n 个 0。

default rel
%define MAXW 10002

section .bss
align 8
s_seen:  resb MAXW
s_fnode: resd MAXW
s_fd:    resd MAXW
s_fed:   resd MAXW
s_dig:   resd MAXW
s_out:   resb MAXW+8

section .text
global crackSafe
crackSafe:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi               ; n
    mov     r13d, esi               ; k
    cmp     r12d, 1
    jne     .general
    ; n == 1：0..k-1 直接拼接
    lea     rbx, [rel s_out]
    xor     ecx, ecx
.one:
    cmp     ecx, r13d
    jge     .one_done
    lea     eax, [rcx + '0']
    movsxd  rdx, ecx
    mov     [rbx + rdx], al
    inc     ecx
    jmp     .one
.one_done:
    movsxd  rax, r13d
    mov     byte [rbx + rax], 0
    mov     rax, rbx
    jmp     .ret

.general:
    mov     eax, 1
    mov     ecx, r12d
.pw1:
    test    ecx, ecx
    jz      .pw1d
    imul    eax, r13d
    dec     ecx
    jmp     .pw1
.pw1d:
    mov     r14d, eax               ; nodes = k^n
    mov     eax, 1
    mov     ecx, r12d
    dec     ecx
.pw2:
    test    ecx, ecx
    jz      .pw2d
    imul    eax, r13d
    dec     ecx
    jmp     .pw2
.pw2d:
    mov     r15d, eax               ; p = k^(n-1)

    lea     r10, [rel s_seen]
    mov     rdi, r10
    xor     eax, eax
    mov     ecx, r14d
    rep     stosb
    mov     byte [r10], 1           ; 窗口 0 已访问
    lea     rbp, [rel s_fnode]
    lea     r8,  [rel s_fd]
    lea     r9,  [rel s_fed]
    lea     r11, [rel s_dig]

    mov     dword [rbp], 0
    mov     dword [r8], 0
    mov     dword [r9], 0
    xor     ebx, ebx                ; ndig
    mov     edi, 1                  ; sp

.dfs:
    test    edi, edi
    jz      .emit
    mov     ecx, edi
    dec     ecx                     ; top
    movsxd  rcx, ecx
    mov     edx, [r8 + rcx*4]
    cmp     edx, r13d
    jge     .pop
    mov     esi, [rbp + rcx*4]
    imul    esi, r13d
    add     esi, edx                ; w
    lea     eax, [rdx + 1]
    mov     [r8 + rcx*4], eax
    movsxd  rax, esi
    cmp     byte [r10 + rax], 0
    jne     .dfs
    mov     byte [r10 + rax], 1
    mov     eax, esi
    xor     edx, edx
    div     r15d                    ; edx = w % p = 子结点
    movsxd  rcx, edi
    mov     [rbp + rcx*4], edx
    mov     dword [r8 + rcx*4], 0
    mov     ecx, esi
    ; 入口 digit = w % k
    mov     eax, esi
    xor     edx, edx
    div     r13d
    movsxd  rcx, edi
    mov     [r9 + rcx*4], edx
    inc     edi
    jmp     .dfs
.pop:
    dec     edi
    test    edi, edi
    jz      .dfs
    movsxd  rcx, edi
    mov     edx, [r9 + rcx*4]
    movsxd  rcx, ebx
    mov     [r11 + rcx*4], edx
    inc     ebx
    jmp     .dfs

.emit:
    lea     rsi, [rel s_out]
    xor     ecx, ecx
.zeros:
    cmp     ecx, r12d
    jge     .rev
    mov     byte [rsi + rcx], '0'
    inc     ecx
    jmp     .zeros
.rev:
    xor     ecx, ecx                ; i
.revloop:
    cmp     ecx, ebx
    jge     .tail
    movsxd  rax, ebx
    dec     eax
    sub     eax, ecx                ; ndig-1-i
    movsxd  rdx, eax
    mov     eax, [r11 + rdx*4]
    add     eax, '0'
    movsxd  rdx, r12d
    add     edx, ecx
    movsxd  rdx, edx
    mov     [rsi + rdx], al
    inc     ecx
    jmp     .revloop
.tail:
    mov     eax, r12d
    add     eax, ebx
    movsxd  rax, eax
    mov     byte [rsi + rax], 0
    mov     rax, rsi
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits