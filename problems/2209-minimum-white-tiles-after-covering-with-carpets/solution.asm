; LeetCode 2209. Minimum White Tiles After Covering With Carpets
; int minimumWhiteTiles(char* floor, int numCarpets, int carpetLen)
;
; dp[i][j]：前 i 块砖用 j 张地毯后仍可见的白砖数
; dp[i][j] = min(dp[i-1][j] + floor[i-1]=='1', dp[max(0,i-L)][j-1])

section .bss
dp09: resd 1004004

section .text
global minimumWhiteTiles
minimumWhiteTiles:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; floor
    mov     r12d, esi                ; numCarpets
    mov     r13d, edx                ; carpetLen
    xor     eax, eax
.sl:
    cmp     byte [rbx + rax], 0
    je      .sld
    inc     eax
    jmp     .sl
.sld:
    mov     r14d, eax                ; n
    cmp     r12d, r14d
    jle     .cap
    mov     r12d, r14d
.cap:
    mov     r15d, r12d
    inc     r15d                     ; C+1 = 列数
    lea     rdi, [rel dp09]
    ; dp[0][*] = 0
    xor     ecx, ecx
.z0:
    cmp     ecx, r15d
    jge     .z0d
    movsxd  rax, ecx
    mov     dword [rdi + rax*4], 0
    inc     ecx
    jmp     .z0
.z0d:
    mov     ebp, 1                   ; i
.i:
    cmp     ebp, r14d
    jg      .idone
    movsxd  rax, ebp
    movzx   r8d, byte [rbx + rax - 1]
    xor     r8d, 0
    cmp     r8d, '1'
    sete    r8b
    movzx   r8d, r8b                 ; w
    ; 上一行偏移
    mov     eax, ebp
    dec     eax
    imul    eax, r15d
    movsxd  r9, eax                  ; prev base
    mov     eax, ebp
    imul    eax, r15d
    movsxd  r10, eax                 ; cur base
    xor     ecx, ecx                 ; j
.j:
    cmp     ecx, r15d
    jge     .jd
    ; 不铺：dp[i-1][j] + w
    lea     rax, [r9 + rcx]
    movsxd  rax, eax
    mov     r11d, [rdi + rax*4]
    add     r11d, r8d
    test    ecx, ecx
    jz      .st
    ; 铺：dp[max(0,i-L)][j-1]
    mov     eax, ebp
    sub     eax, r13d
    test    eax, eax
    jge     .pos
    xor     eax, eax
.pos:
    imul    eax, r15d
    add     eax, ecx
    dec     eax
    movsxd  rax, eax
    mov     edx, [rdi + rax*4]
    cmp     edx, r11d
    jge     .st
    mov     r11d, edx
.st:
    lea     rax, [r10 + rcx]
    movsxd  rax, eax
    mov     [rdi + rax*4], r11d
    inc     ecx
    jmp     .j
.jd:
    inc     ebp
    jmp     .i
.idone:
    mov     eax, r14d
    imul    eax, r15d
    add     eax, r12d
    movsxd  rax, eax
    mov     eax, [rdi + rax*4]
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
