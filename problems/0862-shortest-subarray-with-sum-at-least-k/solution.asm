; 862. Shortest Subarray with Sum at Least K
; int shortestSubarray(int *nums, int numsSize, int k)
; 前缀和 + 单调队列，O(n)。
default rel
section .bss
align 32
pre862: resq 100001
dq862:  resd 100001
section .text
global shortestSubarray
shortestSubarray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    movsxd  r14, edx
    lea     rbx, [rel pre862]
    lea     rbp, [rel dq862]
    mov     qword [rbx], 0
    xor     ecx, ecx
.pre:
    cmp     ecx, r13d
    jge     .pred
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    add     rdx, [rbx + rax*8]
    mov     [rbx + rax*8 + 8], rdx
    inc     ecx
    jmp     .pre
.pred:
    xor     r8d, r8d
    xor     r9d, r9d
    mov     dword [rbp], 0
    inc     r9d
    mov     r15d, r13d
    inc     r15d
    xor     r10d, r10d
.jl:
    cmp     r10d, r13d
    jg      .jd
.wh:
    cmp     r8d, r9d
    jge     .whd
    movsxd  rax, r8d
    movsxd  rcx, dword [rbp + rax*4]
    mov     rdx, [rbx + r10*8]
    sub     rdx, [rbx + rcx*8]
    cmp     rdx, r14
    jl      .whd
    mov     eax, r10d
    sub     eax, ecx
    cmp     eax, r15d
    jge     .wsk
    mov     r15d, eax
.wsk:
    inc     r8d
    jmp     .wh
.whd:
.wb:
    cmp     r8d, r9d
    jge     .wbd
    mov     eax, r9d
    dec     eax
    movsxd  rax, eax
    movsxd  rcx, dword [rbp + rax*4]
    mov     rdx, [rbx + rcx*8]
    cmp     rdx, [rbx + r10*8]
    jl      .wbd
    dec     r9d
    jmp     .wb
.wbd:
    mov     [rbp + r9*4], r10d
    inc     r9d
    inc     r10d
    jmp     .jl
.jd:
    cmp     r15d, r13d
    jle     .fin
    mov     r15d, -1
.fin:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits