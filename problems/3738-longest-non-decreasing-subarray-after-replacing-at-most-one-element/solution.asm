; LeetCode 3738. Longest Non-Decreasing Subarray After Replacing At Most One Element
; int longestSubarray(int* nums, int numsSize)
;
default rel

section .bss
align 4
ln8:    resd 100005
rn8:    resd 100005

section .text
global longestSubarray
longestSubarray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jnz     .go
    xor     eax, eax
    jmp     .ret
.go:
    lea     r14, [rel ln8]
    lea     r15, [rel rn8]
    mov     dword [r14], 1
    mov     ecx, 1
.ll:
    cmp     ecx, r13d
    jge     .lld
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    mov     eax, ecx
    dec     eax
    movsxd  rax, eax
    movsxd  r8, dword [r12 + rax*4]
    cmp     r8, rdx
    jg      .l1
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4 - 4]
    inc     edx
    mov     [r14 + rax*4], edx
    jmp     .ln
.l1:
    movsxd  rax, ecx
    mov     dword [r14 + rax*4], 1
.ln:
    inc     ecx
    jmp     .ll
.lld:
    mov     eax, r13d
    dec     eax
    movsxd  rax, eax
    mov     dword [r15 + rax*4], 1
    mov     ecx, r13d
    sub     ecx, 2
.rl:
    test    ecx, ecx
    js      .rld
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    lea     r8d, [ecx + 1]
    movsxd  r8, r8d
    movsxd  r9, dword [r12 + r8*4]
    cmp     rdx, r9
    jg      .r1
    mov     edx, [r15 + r8*4]
    inc     edx
    mov     [r15 + rax*4], edx
    jmp     .rn
.r1:
    mov     dword [r15 + rax*4], 1
.rn:
    dec     ecx
    jmp     .rl
.rld:
    mov     ebx, 1
    xor     ebp, ebp
.el:
    cmp     ebp, r13d
    jge     .eld
    mov     r8d, 1
    test    ebp, ebp
    jz      .no1
    movsxd  rax, ebp
    mov     edx, [r14 + rax*4 - 4]
    inc     edx
    mov     r8d, edx
.no1:
    mov     eax, r13d
    dec     eax
    cmp     ebp, eax
    jge     .no2
    movsxd  rax, ebp
    mov     edx, [r15 + rax*4 + 4]
    inc     edx
    cmp     edx, r8d
    jle     .no2
    mov     r8d, edx
.no2:
    test    ebp, ebp
    jz      .no3
    mov     eax, r13d
    dec     eax
    cmp     ebp, eax
    jge     .no3
    movsxd  rax, ebp
    movsxd  rdx, dword [r12 + rax*4 - 4]
    movsxd  r9, dword [r12 + rax*4 + 4]
    cmp     rdx, r9
    jg      .no3
    mov     edx, [r14 + rax*4 - 4]
    add     edx, [r15 + rax*4 + 4]
    inc     edx
    cmp     edx, r8d
    jle     .no3
    mov     r8d, edx
.no3:
    cmp     r8d, ebx
    jle     .en
    mov     ebx, r8d
.en:
    inc     ebp
    jmp     .el
.eld:
    mov     eax, ebx
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
