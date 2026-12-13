; 823. Binary Trees With Factors
; int numFactoredBinaryTrees(int *arr, int n)
; 拷贝 + 插入排序 + 开放寻址哈希查因子，dp[i] = 1 + sum(dp[j]*dp[k])。
default rel
section .bss
align 32
a823:  resd 1024
dp823: resd 1024
hv823: resd 2048
hi823: resd 2048
section .text
global numFactoredBinaryTrees
numFactoredBinaryTrees:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel a823]
    lea     r15, [rel dp823]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [r12 + rax*4]
    mov     [r14 + rax*4], edx
    mov     dword [r15 + rax*4], 1
    inc     ecx
    jmp     .cp
.cpd:
    mov     ebx, 1
.s1:
    cmp     ebx, r13d
    jge     .s1d
    movsxd  rax, ebx
    mov     ebp, [r14 + rax*4]
    mov     ecx, ebx
    dec     ecx
.s2:
    test    ecx, ecx
    js      .s3
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    cmp     edx, ebp
    jle     .s3
    mov     [r14 + rax*4 + 4], edx
    dec     ecx
    jmp     .s2
.s3:
    movsxd  rax, ecx
    mov     [r14 + rax*4 + 4], ebp
    inc     ebx
    jmp     .s1
.s1d:
    lea     rdi, [rel hv823]
    lea     rsi, [rel hi823]
    xor     ecx, ecx
.hz:
    cmp     ecx, 2048
    jge     .hzd
    mov     dword [rsi + rcx*4], 0
    inc     ecx
    jmp     .hz
.hzd:
    xor     ecx, ecx
.hb:
    cmp     ecx, r13d
    jge     .hbd
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    mov     r8d, edx
    imul    r8d, r8d, 2654435761
    shr     r8d, 21
.hp:
    movsxd  r9, r8d
    mov     r10d, [rsi + r9*4]
    test    r10d, r10d
    jz      .hput
    inc     r8d
    and     r8d, 2047
    jmp     .hp
.hput:
    mov     [rdi + r9*4], edx
    mov     r10d, ecx
    inc     r10d
    mov     [rsi + r9*4], r10d
    inc     ecx
    jmp     .hb
.hbd:
    xor     ebx, ebx
.i:
    cmp     ebx, r13d
    jge     .id
    xor     ebp, ebp
.j:
    cmp     ebp, ebx
    jge     .jd
    movsxd  rax, ebx
    mov     r8d, [r14 + rax*4]
    movsxd  rax, ebp
    mov     ecx, [r14 + rax*4]
    mov     eax, r8d
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .jn
    mov     r9d, eax
    mov     r8d, r9d
    imul    r8d, r8d, 2654435761
    shr     r8d, 21
.hl:
    movsxd  r10, r8d
    mov     r11d, [rsi + r10*4]
    test    r11d, r11d
    jz      .jn
    mov     eax, [rdi + r10*4]
    cmp     eax, r9d
    je      .found
    inc     r8d
    and     r8d, 2047
    jmp     .hl
.found:
    dec     r11d
    movsxd  rdi, ebp
    mov     r9d, [r15 + rdi*4]
    movsxd  r11, r11d
    mov     r10d, [r15 + r11*4]
    mov     r8, r9
    imul    r8, r10
    mov     rax, r8
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     esi, edx
    movsxd  rax, ebx
    add     esi, [r15 + rax*4]
    mov     [r15 + rax*4], esi
    lea     rdi, [rel hv823]
    lea     rsi, [rel hi823]
.jn:
    inc     ebp
    jmp     .j
.jd:
    inc     ebx
    jmp     .i
.id:
    xor     r8d, r8d
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sumd
    movsxd  rax, ecx
    mov     eax, [r15 + rax*4]
    add     r8, rax
    inc     ecx
    jmp     .sum
.sumd:
    mov     rax, r8
    mov     rcx, 1000000007
    xor     edx, edx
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