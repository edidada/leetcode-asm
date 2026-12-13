; 312. Burst Balloons -- 区间 DP，两端补 1
default rel
section .text
global maxCoins
maxCoins:
    push    rbx
    push    rbp
    mov     ebx, esi
    test    ebx, ebx
    jz      .zero
    lea     r8, [rel a312]
    mov     dword [r8], 1
    movsxd  rax, ebx
    mov     dword [r8 + rax*4 + 4], 1
    xor     ecx, ecx
.cp:
    cmp     ecx, ebx
    jge     .cpd
    movsxd  r9, ecx
    mov     edx, [rdi + r9*4]
    mov     [r8 + r9*4 + 4], edx
    inc     ecx
    jmp     .cp
.cpd:
    lea     r11, [rel dp312]
    mov     ecx, 1
.len:
    cmp     ecx, ebx
    jg      .done
    mov     r9d, 1
.ii:
    mov     eax, ebx
    sub     eax, ecx
    inc     eax
    cmp     r9d, eax
    jg      .lennext
    mov     r10d, r9d
    add     r10d, ecx
    dec     r10d
    xor     edx, edx
    mov     eax, r9d
.kk:
    cmp     eax, r10d
    jg      .kset
    movsxd  rsi, r9d
    mov     edi, [r8 + rsi*4 - 4]
    movsxd  rsi, eax
    imul    edi, dword [r8 + rsi*4]
    movsxd  rsi, r10d
    imul    edi, dword [r8 + rsi*4 + 4]
    movsxd  rsi, r9d
    imul    rsi, rsi, 302
    movsxd  rbp, eax
    dec     rbp
    add     rsi, rbp
    add     edi, [r11 + rsi*4]
    movsxd  rsi, eax
    inc     rsi
    imul    rsi, rsi, 302
    movsxd  rbp, r10d
    add     rsi, rbp
    add     edi, [r11 + rsi*4]
    cmp     edi, edx
    jle     .knext
    mov     edx, edi
.knext:
    inc     eax
    jmp     .kk
.kset:
    movsxd  rsi, r9d
    imul    rsi, rsi, 302
    movsxd  rbp, r10d
    add     rsi, rbp
    mov     [r11 + rsi*4], edx
    inc     r9d
    jmp     .ii
.lennext:
    inc     ecx
    jmp     .len
.done:
    movsxd  rsi, ebx
    add     rsi, 302
    mov     eax, [r11 + rsi*4]
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     rbp
    pop     rbx
    ret

section .bss
align 4
a312: resd 302
dp312: resd 91204