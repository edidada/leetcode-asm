; LeetCode 1340. Jump Game V
; int maxJumps(int* arr, int arrSize, int d)
;
; 记忆化搜索：从 i 出发只能跳到比 arr[i] 小的格子，左右各最多 d 步。

section .bss
align 16
dp40:  resd 1000
garr40: resq 1
gn40:  resd 1
gd40:  resd 1

section .text
; edi = i  => eax = 从 i 出发的最长跳跃数
j40:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     r12d, edi
    lea     r8, [rel dp40]
    mov     eax, [r8 + r12*4]
    test    eax, eax
    jnz     .ret

    mov     rbx, [rel garr40]
    mov     r13d, 1                   ; best
    ; 向左
    mov     r14d, r12d
    dec     r14d
.lt:
    test    r14d, r14d
    js      .lld
    mov     eax, r12d
    sub     eax, [rel gd40]
    cmp     r14d, eax
    jl      .lld
    movsxd  rax, r14d
    mov     eax, [rbx + rax*4]
    cmp     eax, [rbx + r12*4]
    jge     .lld
    mov     edi, r14d
    call    j40
    inc     eax
    cmp     eax, r13d
    jle     .ltn
    mov     r13d, eax
.ltn:
    dec     r14d
    jmp     .lt
.lld:
    ; 向右
    mov     r14d, r12d
    inc     r14d
.rt:
    cmp     r14d, [rel gn40]
    jge     .rd
    mov     eax, r12d
    add     eax, [rel gd40]
    cmp     r14d, eax
    jg      .rd
    movsxd  rax, r14d
    mov     eax, [rbx + rax*4]
    cmp     eax, [rbx + r12*4]
    jge     .rd
    mov     edi, r14d
    call    j40
    inc     eax
    cmp     eax, r13d
    jle     .rtn
    mov     r13d, eax
.rtn:
    inc     r14d
    jmp     .rt
.rd:
    lea     r8, [rel dp40]
    mov     [r8 + r12*4], r13d
    mov     eax, r13d
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global maxJumps
maxJumps:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     [rel garr40], rdi
    mov     [rel gn40], esi
    mov     [rel gd40], edx
    lea     rdi, [rel dp40]
    mov     ecx, 1000
    xor     eax, eax
    rep stosd
    mov     r12d, [rel gn40]
    xor     r13d, r13d                ; ans
    xor     r14d, r14d                ; i
.l:
    cmp     r14d, r12d
    jge     .d
    mov     edi, r14d
    call    j40
    cmp     eax, r13d
    jle     .ln
    mov     r13d, eax
.ln:
    inc     r14d
    jmp     .l
.d:
    mov     eax, r13d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits