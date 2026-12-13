; 879. Profitable Schemes
; int profitableSchemes(int n, int minProfit, int *group, int *profit, int groupSize, int profitSize)
; dp[j][k] = 用 j 个人、利润封顶 k 的方案数；按犯罪逐个倒序更新。
default rel
section .bss
align 32
dp879: resd 10201
section .text
global profitableSchemes
profitableSchemes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15, rcx
    mov     ebp, r8d
    lea     rbx, [rel dp879]
    mov     ecx, 10201
    xor     eax, eax
.z:
    mov     [rbx + rcx*4 - 4], eax
    dec     ecx
    jnz     .z
    mov     dword [rbx], 1
    xor     esi, esi
.cl:
    cmp     esi, ebp
    jge     .cld
    movsxd  rax, esi
    mov     r9d, [r14 + rax*4]
    mov     r8d, [r15 + rax*4]
    movsxd  rdx, r9d
    imul    rdx, rdx, 404
    mov     r10d, r12d
.jl:
    cmp     r10d, r9d
    jl      .jn
    movsxd  rax, r10d
    imul    rax, rax, 404
    lea     r11, [rbx + rax]
    mov     rdi, r11
    sub     rdi, rdx
    mov     ecx, r13d
.kl:
    test    ecx, ecx
    js      .kd
    mov     eax, ecx
    sub     eax, r8d
    jns     .kok
    xor     eax, eax
.kok:
    movsxd  rax, eax
    mov     eax, [rdi + rax*4]
    add     eax, [r11 + rcx*4]
    cmp     eax, 1000000007
    jb      .nm
    sub     eax, 1000000007
.nm:
    mov     [r11 + rcx*4], eax
    dec     ecx
    jmp     .kl
.kd:
    dec     r10d
    jmp     .jl
.jn:
    inc     esi
    jmp     .cl
.cld:
    xor     r8d, r8d
    xor     r9d, r9d
.sl:
    cmp     r8d, r12d
    jg      .sld
    movsxd  rax, r8d
    imul    rax, rax, 404
    add     rax, rbx
    movsxd  rcx, r13d
    mov     eax, [rax + rcx*4]
    add     r9d, eax
    cmp     r9d, 1000000007
    jb      .snm
    sub     r9d, 1000000007
.snm:
    inc     r8d
    jmp     .sl
.sld:
    mov     eax, r9d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits