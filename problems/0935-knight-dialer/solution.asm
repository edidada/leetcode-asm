; LeetCode 935. Knight Dialer
; int knightDialer(int n)
;
; DP：a[d] 为当前长度下以数字 d 结尾的走法数，按下标转移表把 a 累加到 b 上，滚动 n-1 轮。

%define MOD 1000000007

section .rodata
align 4
nb:
    dd 4, 6, -1, -1
    dd 6, 8, -1, -1
    dd 7, 9, -1, -1
    dd 4, 8, -1, -1
    dd 0, 3, 9, -1
    dd -1, -1, -1, -1
    dd 0, 1, 7, -1
    dd 2, 6, -1, -1
    dd 1, 3, -1, -1
    dd 2, 4, -1, -1

section .bss
align 4
a: resd 12
b: resd 12

section .text
global knightDialer
knightDialer:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi
    lea     r13, [rel a]
    lea     r14, [rel b]
    lea     r15, [rel nb]

    xor     ecx, ecx
.init:
    cmp     ecx, 10
    jge     .initd
    movsxd  rax, ecx
    mov     dword [r13 + rax*4], 1
    inc     ecx
    jmp     .init
.initd:
    mov     ebp, 1
.step:
    cmp     ebp, r12d
    jge     .sum
    xor     ecx, ecx
.z:
    cmp     ecx, 10
    jge     .zd
    movsxd  rax, ecx
    mov     dword [r14 + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r8d, r8d           ; d
.d:
    cmp     r8d, 10
    jge     .dd
    movsxd  rax, r8d
    mov     r9d, [r13 + rax*4]     ; 当前计数
    test    r9d, r9d
    jz      .dn
    mov     eax, r8d
    shl     eax, 4
    movsxd  rax, eax
    add     rax, r15
    xor     r10d, r10d         ; 邻接槽
.slot:
    cmp     r10d, 4
    jge     .dn
    movsxd  rcx, r10d
    mov     edx, [rax + rcx*4]
    test    edx, edx
    js      .dn
    movsxd  rcx, edx
    mov     edi, [r14 + rcx*4]
    add     edi, r9d
    mov     r11d, edi
    sub     r11d, MOD
    cmp     r11d, 0
    jge     .wrap
    mov     r11d, edi
.wrap:
    mov     [r14 + rcx*4], r11d
    inc     r10d
    jmp     .slot
.dn:
    inc     r8d
    jmp     .d
.dd:
    xor     ecx, ecx
.cp:
    cmp     ecx, 10
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    mov     [r13 + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    inc     ebp
    jmp     .step
.sum:
    xor     r8, r8
    xor     ecx, ecx
.sl:
    cmp     ecx, 10
    jge     .sld
    movsxd  rax, ecx
    movsxd  rdx, dword [r13 + rax*4]
    add     r8, rdx
    inc     ecx
    jmp     .sl
.sld:
    mov     rax, r8
    xor     edx, edx
    mov     ecx, MOD
    div     rcx
    mov     eax, edx
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits