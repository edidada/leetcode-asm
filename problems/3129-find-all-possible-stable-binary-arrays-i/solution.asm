; LeetCode 3129. Find All Possible Stable Binary Arrays I
; int numberOfStableArrays(int zero, int one, int limit)
;
default rel

section .bss
align 4
zd0:    resd 40411
zd1:    resd 40411

section .text
global numberOfStableArrays
numberOfStableArrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32
    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx
    lea     r15d, [r13d + 1]
    mov     eax, r12d
    inc     eax
    imul    eax, r15d
    mov     [rsp], eax
    lea     rdi, [rel zd0]
    mov     ecx, [rsp]
    xor     eax, eax
    rep stosd
    lea     rdi, [rel zd1]
    mov     ecx, [rsp]
    xor     eax, eax
    rep stosd
    lea     rbx, [rel zd0]
    lea     rbp, [rel zd1]
    xor     r8d, r8d
.zl:
    cmp     r8d, r12d
    jg      .zd
    xor     r9d, r9d
.ol:
    cmp     r9d, r13d
    jg      .od
    xor     r11d, r11d
    test    r9d, r9d
    jnz     .z0n
    test    r8d, r8d
    jz      .z0s
    cmp     r8d, r14d
    jg      .z0s
    mov     r11d, 1
    jmp     .z0s
.z0n:
    test    r8d, r8d
    jz      .z0s
    mov     r10d, r14d
    cmp     r10d, r8d
    jle     .z0m
    mov     r10d, r8d
.z0m:
    xor     esi, esi
    mov     ecx, 1
.z0l:
    cmp     ecx, r10d
    jg      .z0ld
    mov     eax, r8d
    sub     eax, ecx
    imul    eax, r15d
    add     eax, r9d
    cdqe
    mov     edx, [rbp + rax*4]
    add     rsi, rdx
    inc     ecx
    jmp     .z0l
.z0ld:
    mov     rax, rsi
    xor     edx, edx
    mov     rdi, 1000000007
    div     rdi
    mov     r11d, edx
.z0s:
    mov     eax, r8d
    imul    eax, r15d
    add     eax, r9d
    cdqe
    mov     [rbx + rax*4], r11d
    xor     r11d, r11d
    test    r8d, r8d
    jnz     .z1z
    test    r9d, r9d
    jz      .z1s
    cmp     r9d, r14d
    jg      .z1s
    mov     r11d, 1
    jmp     .z1s
.z1z:
    test    r9d, r9d
    jz      .z1s
    mov     r10d, r14d
    cmp     r10d, r9d
    jle     .z1m
    mov     r10d, r9d
.z1m:
    xor     esi, esi
    mov     ecx, 1
.z1l:
    cmp     ecx, r10d
    jg      .z1ld
    mov     edi, r9d
    sub     edi, ecx
    mov     eax, r8d
    imul    eax, r15d
    add     eax, edi
    cdqe
    mov     edx, [rbx + rax*4]
    add     rsi, rdx
    inc     ecx
    jmp     .z1l
.z1ld:
    mov     rax, rsi
    xor     edx, edx
    mov     rdi, 1000000007
    div     rdi
    mov     r11d, edx
.z1s:
    mov     eax, r8d
    imul    eax, r15d
    add     eax, r9d
    cdqe
    mov     [rbp + rax*4], r11d
    inc     r9d
    jmp     .ol
.od:
    inc     r8d
    jmp     .zl
.zd:
    mov     eax, r12d
    imul    eax, r15d
    add     eax, r13d
    cdqe
    mov     r10d, [rbx + rax*4]
    mov     r11d, [rbp + rax*4]
    mov     eax, r10d
    add     eax, r11d
    cdqe
    xor     edx, edx
    mov     rdi, 1000000007
    div     rdi
    mov     eax, edx
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
