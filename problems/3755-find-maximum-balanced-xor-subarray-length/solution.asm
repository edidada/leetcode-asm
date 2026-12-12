; LeetCode 3755. Find Maximum Balanced XOR Subarray Length
; int maxBalancedSubarray(int* nums, int numsSize)
;
default rel

section .bss
align 8
h1x:    resq 262144
h2x:    resq 262144
hvx:    resd 262144

section .text
global maxBalancedSubarray
maxBalancedSubarray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     rdi, [rel h1x]
    mov     rax, -1
    mov     ecx, 262144
    rep stosq
    ; 前缀 p=0：(0, 0) 首次位置 0
    mov     qword [rel h1x], 0
    mov     qword [rel h2x], 0
    mov     dword [rel hvx], 0
    xor     r14, r14
    xor     ebx, ebx
    xor     ebp, ebp
    xor     r15d, r15d
.l:
    cmp     r15d, r13d
    jge     .ld
    movsxd  rax, r15d
    mov     eax, [r12 + rax*4]
    xor     r14d, eax
    test    eax, 1
    jnz     .odd
    inc     ebx
    jmp     .u
.odd:
    dec     ebx
.u:
    inc     r15d
    movsxd  rdi, r14d
    movsxd  rsi, ebx
    mov     rax, rdi
    imul    rax, rax, 1000003
    mov     rcx, rsi
    imul    rcx, rcx, 1000033
    add     rax, rcx
    and     rax, 262143
.pr:
    lea     r8, [rel h1x]
    mov     rcx, [r8 + rax*8]
    cmp     rcx, -1
    je      .ins
    cmp     rcx, rdi
    jne     .nx
    lea     r9, [rel h2x]
    cmp     [r9 + rax*8], rsi
    je      .hit
.nx:
    inc     rax
    and     rax, 262143
    jmp     .pr
.ins:
    mov     [r8 + rax*8], rdi
    lea     r9, [rel h2x]
    mov     [r9 + rax*8], rsi
    lea     r9, [rel hvx]
    mov     [r9 + rax*4], r15d
    jmp     .l
.hit:
    lea     r9, [rel hvx]
    mov     edx, r15d
    sub     edx, [r9 + rax*4]
    cmp     edx, ebp
    jle     .l
    mov     ebp, edx
    jmp     .l
.ld:
    mov     eax, ebp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
