; LeetCode 1406. Stone Game III
; char* stoneGameIII(int* stoneValue, int stoneValueSize)
;
; dp[i] = 从第 i 堆开始、当前玩家能拿到的「分差」最大值：
; dp[i] = max_{k=1..3} (v[i..i+k-1] - dp[i+k])

section .bss
align 16
dp06: resd 50005

section .text
global stoneGameIII
stoneGameIII:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel dp06]
    movsxd  rax, r12d
    mov     dword [r13 + rax*4], 0

    mov     ecx, r12d
    dec     ecx
.l:
    test    ecx, ecx
    js      .fin
    mov     r14d, -2000000000         ; best
    xor     r15d, r15d                ; 前缀和
    mov     edx, 1
.k:
    cmp     edx, 3
    jg      .kd
    lea     eax, [rcx + rdx]
    cmp     eax, r12d
    jg      .kd
    lea     eax, [rcx + rdx]
    dec     eax
    movsxd  rax, eax
    add     r15d, [rbx + rax*4]
    lea     eax, [rcx + rdx]
    movsxd  rax, eax
    mov     eax, [r13 + rax*4]
    mov     esi, r15d
    sub     esi, eax
    cmp     esi, r14d
    jle     .kn
    mov     r14d, esi
.kn:
    inc     edx
    jmp     .k
.kd:
    movsxd  rax, ecx
    mov     [r13 + rax*4], r14d
    dec     ecx
    jmp     .l
.fin:
    mov     eax, [r13]
    test    eax, eax
    jg      .alice
    jl      .bob
    lea     rax, [rel sTie]
    jmp     .ret
.alice:
    lea     rax, [rel sAlice]
    jmp     .ret
.bob:
    lea     rax, [rel sBob]
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .rodata
sAlice: db 'Alice', 0
sBob:   db 'Bob', 0
sTie:   db 'Tie', 0

section .note.GNU-stack noalloc noexec nowrite progbits
