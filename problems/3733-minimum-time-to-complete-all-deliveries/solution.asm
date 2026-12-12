; LeetCode 3733. Minimum Time to Complete All Deliveries
; long long minimumTime(int* d, int dSize, int* r, int rSize)
;
default rel

section .text
global minimumTime
minimumTime:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r8d, [rdi]
    mov     r9d, [rdi + 4]
    mov     r14d, [rdx]
    mov     r15d, [rdx + 4]
    mov     eax, r14d
    mov     ecx, r15d
.g:
    test    ecx, ecx
    jz      .gd
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    mov     ecx, edx
    jmp     .g
.gd:
    mov     ecx, eax
    mov     eax, r14d
    xor     edx, edx
    div     ecx
    imul    eax, r15d
    mov     ebx, eax
    movsxd  rbx, ebx
    mov     ebp, r8d
    add     ebp, r9d
    mov     r12, 1
    movsxd  r13, ebp
    shl     r13, 2
    add     r13, 4
.bs:
    cmp     r12, r13
    jge     .done
    mov     rax, r12
    add     rax, r13
    shr     rax, 1
    mov     r10, rax
    ; cap1
    xor     edx, edx
    movsxd  rcx, r14d
    div     rcx
    mov     r11, r10
    sub     r11, rax
    movsxd  rax, r8d
    cmp     r11, rax
    jl      .no
    ; cap2
    mov     rax, r10
    xor     edx, edx
    movsxd  rcx, r15d
    div     rcx
    mov     r11, r10
    sub     r11, rax
    movsxd  rax, r9d
    cmp     r11, rax
    jl      .no
    ; union
    mov     rax, r10
    xor     edx, edx
    div     rbx
    mov     r11, r10
    sub     r11, rax
    movsxd  rax, ebp
    cmp     r11, rax
    jl      .no
    mov     r13, r10
    jmp     .bs
.no:
    lea     r12, [r10 + 1]
    jmp     .bs
.done:
    mov     rax, r12
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
