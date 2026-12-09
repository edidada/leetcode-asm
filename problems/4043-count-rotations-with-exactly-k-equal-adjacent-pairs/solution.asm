; LeetCode 4043. Count Rotations With Exactly K Equal Adjacent Pairs
; int countRotations(char *s, int k)
; 设环上相邻相等对总数为 T。旋转 r 后丢掉的是"起点为 (r+n-1) mod n"的那一对，
; 因此该旋转的得分 = T - eq[(r+n-1) mod n]，统计等于 k 的旋转个数。
;
; System V AMD64 ABI: rdi = s, esi = k

default rel

section .bss
align 8
cr_eq:      resb 100005

section .text
global countRotations
countRotations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13d, esi               ; k
    xor     ecx, ecx
.len:
    cmp     byte [r12 + rcx], 0
    je      .eqinit
    inc     ecx
    jmp     .len

.eqinit:
    mov     r14d, ecx               ; n
    test    r14d, r14d
    jz      .zero
    lea     r15, [rel cr_eq]
    xor     r8d, r8d                ; T
    xor     ecx, ecx
.mark:
    cmp     ecx, r14d
    jge     .countinit
    lea     eax, [rcx + 1]
    cmp     eax, r14d
    jl      .nextok
    xor     eax, eax                ; 回绕到 0
.nextok:
    movsxd  r9, ecx
    movzx   ebx, byte [r12 + r9]
    movsxd  r10, eax
    cmp     bl, [r12 + r10]
    jne     .noeq
    mov     byte [r15 + r9], 1
    inc     r8d
    jmp     .marknext
.noeq:
    mov     byte [r15 + r9], 0
.marknext:
    inc     ecx
    jmp     .mark

.countinit:
    xor     r9d, r9d                ; 旋转个数
    xor     ecx, ecx
.rloop:
    cmp     ecx, r14d
    jge     .done
    lea     eax, [rcx + 1]
    xor     edx, edx
    div     r14d                    ; edx = (r + 1) mod n
    ; 需要 (r + n - 1) mod n，等价于 (r - 1) mod n
    mov     eax, ecx
    add     eax, r14d
    dec     eax
    xor     edx, edx
    div     r14d
    movsxd  r10, edx
    movzx   r11d, byte [r15 + r10]
    mov     eax, r8d
    sub     eax, r11d
    cmp     eax, r13d
    jne     .rnext
    inc     r9d
.rnext:
    inc     ecx
    jmp     .rloop

.done:
    mov     eax, r9d
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits