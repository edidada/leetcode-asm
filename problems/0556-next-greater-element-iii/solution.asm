; LeetCode 556. Next Greater Element III
; int nextGreaterElement3(int n)
; 十进制位求下一个排列；不存在或超过 INT_MAX 返回 -1。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global nextGreaterElement3
nextGreaterElement3:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    movsxd  r12, edi
    lea     r13, [rel d556]
    xor     r14d, r14d
    mov     eax, r12d
    mov     ecx, 10
.dig:
    xor     edx, edx
    div     ecx
    add     edx, '0'
    mov     [r13 + r14], dl
    inc     r14d
    test    eax, eax
    jnz     .dig
    xor     ebx, ebx
    mov     ecx, r14d
    dec     ecx
.rev:
    cmp     ebx, ecx
    jge     .revd
    mov     al, [r13 + rbx]
    mov     dl, [r13 + rcx]
    mov     [r13 + rbx], dl
    mov     [r13 + rcx], al
    inc     ebx
    dec     ecx
    jmp     .rev
.revd:
    lea     ecx, [r14d - 2]
.pivot:
    test    ecx, ecx
    js      .none
    movsxd  rax, ecx
    movzx   ebx, byte [r13 + rax]
    movzx   edx, byte [r13 + rax + 1]
    cmp     ebx, edx
    jl      .found
    dec     ecx
    jmp     .pivot
.found:
    mov     ebp, ecx
    lea     ecx, [r14d - 1]
.findj:
    movsxd  rax, ecx
    movzx   edx, byte [r13 + rax]
    movsxd  r8, ebp
    movzx   ebx, byte [r13 + r8]
    cmp     edx, ebx
    jg      .swap
    dec     ecx
    jmp     .findj
.swap:
    movsxd  r8, ebp
    mov     r9b, [r13 + r8]
    mov     [r13 + r8], dl
    movsxd  rax, ecx
    mov     [r13 + rax], r9b
    lea     ebx, [rbp + 1]
    lea     ecx, [r14d - 1]
.rev2:
    cmp     ebx, ecx
    jge     .build
    movsxd  rax, ebx
    movsxd  r8, ecx
    mov     al, [r13 + rax]
    mov     dl, [r13 + r8]
    mov     [r13 + r8], al
    movsxd  rax, ebx
    mov     [r13 + rax], dl
    inc     ebx
    dec     ecx
    jmp     .rev2
.build:
    xor     rax, rax
    xor     ebx, ebx
.b:
    cmp     ebx, r14d
    jge     .bd
    movsxd  rcx, ebx
    imul    rax, rax, 10
    movzx   edx, byte [r13 + rcx]
    sub     edx, '0'
    add     rax, rdx
    inc     ebx
    jmp     .b
.bd:
    cmp     rax, 2147483647
    jg      .none
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.none:
    mov     eax, -1
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
d556: resb 32

section .note.GNU-stack noalloc noexec nowrite progbits
