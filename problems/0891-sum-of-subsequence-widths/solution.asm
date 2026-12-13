; 891. Sum of Subsequence Widths
; int sumSubseqWidths(int *nums, int numsSize)
; 升序后 sum a[i]*(2^i - 2^(n-1-i))；值域 <= 1e5 用计数排序。
default rel
section .bss
align 32
cnt891: resd 100002
pw891: resd 100002
section .text
global sumSubseqWidths
sumSubseqWidths:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r13, rdi
    mov     r12d, esi
    lea     rbx, [rel cnt891]
    lea     rbp, [rel pw891]
    test    r12d, r12d
    jnz     .go
    xor     eax, eax
    jmp     .ret
.go:
    mov     ecx, 100002
    xor     eax, eax
.z:
    mov     [rbx + rcx*4 - 4], eax
    dec     ecx
    jnz     .z
    xor     ecx, ecx
    mov     r14d, 1000000007
.cnt:
    cmp     ecx, r12d
    jge     .cntd
    movsxd  rax, ecx
    movsxd  rdx, dword [r13 + rax*4]
    inc     dword [rbx + rdx*4]
    inc     ecx
    jmp     .cnt
.cntd:
    mov     dword [rbp], 1
    mov     ecx, 1
.pw:
    cmp     ecx, r12d
    jge     .pwd
    mov     eax, [rbp + rcx*4 - 4]
    add     eax, eax
    cmp     eax, r14d
    jb      .pwn
    sub     eax, r14d
.pwn:
    mov     [rbp + rcx*4], eax
    inc     ecx
    jmp     .pw
.pwd:
    xor     r15d, r15d
    xor     r8d, r8d
    xor     r9d, r9d
.v:
    cmp     r8d, 100000
    jg      .vd
    mov     r10d, [rbx + r8*4]
.rep:
    test    r10d, r10d
    jle     .repd
    movsxd  rax, r9d
    mov     ecx, [rbp + rax*4]
    mov     edx, r12d
    dec     edx
    sub     edx, r9d
    movsxd  rdx, edx
    sub     ecx, [rbp + rdx*4]
    jns     .pos
    add     ecx, r14d
.pos:
    movsxd  rax, r8d
    movsxd  rcx, ecx
    imul    rax, rcx
    xor     edx, edx
    mov     ecx, r14d
    div     rcx
    add     r15d, edx
    cmp     r15d, r14d
    jb      .nm
    sub     r15d, r14d
.nm:
    dec     r10d
    inc     r9d
    jmp     .rep
.repd:
    inc     r8d
    jmp     .v
.vd:
    mov     eax, r15d
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits