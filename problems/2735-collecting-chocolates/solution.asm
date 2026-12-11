; LeetCode 2735. Collecting Chocolates
; long long minCost(int* nums, int numsSize, int x)
;
; 枚举旋转次数 j：cost = j*x + Σ_i min(cur[i])，其中 cur[i] 逐步吸收 nums[(i+j) % n]。

section .bss
cur2735: resd 1005

section .text
global minCost
minCost:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx               ; x
    lea     rdi, [rel cur2735]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    mov     r14, -1                 ; best
    xor     r15d, r15d              ; j
.j:
    cmp     r15d, r12d
    jge     .jd
    mov     eax, r15d
    imul    eax, r13d
    movsxd  r8, eax
    lea     rdi, [rel cur2735]
    xor     ecx, ecx
.s:
    cmp     ecx, r12d
    jge     .sd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    movsxd  rdx, edx
    add     r8, rdx
    inc     ecx
    jmp     .s
.sd:
    cmp     r14, -1
    je      .upd
    cmp     r8, r14
    jge     .noupd
.upd:
    mov     r14, r8
.noupd:
    lea     rdi, [rel cur2735]
    xor     ecx, ecx
.u:
    cmp     ecx, r12d
    jge     .ud
    mov     eax, ecx
    add     eax, r15d
    inc     eax
    cmp     eax, r12d
    jl      .um
    sub     eax, r12d
.um:
    movsxd  rax, eax
    mov     edx, [rbx + rax*4]
    movsxd  rax, ecx
    mov     r10d, [rdi + rax*4]
    cmp     edx, r10d
    jge     .un
    mov     [rdi + rax*4], edx
.un:
    inc     ecx
    jmp     .u
.ud:
    inc     r15d
    jmp     .j
.jd:
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
