; LeetCode 1392. Longest Happy Prefix
; char* longestPrefix(char* s)
;
; KMP 失败函数：pi[n-1] 就是「最长的真前缀同时也是后缀」的长度。

section .bss
align 16
nx92: resd 100005
ob92: resb 100005

section .text
global longestPrefix
longestPrefix:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    xor     r12d, r12d
.sl:
    cmp     byte [rbx + r12], 0
    je      .sld
    inc     r12d
    jmp     .sl
.sld:
    lea     rdi, [rel nx92]
    mov     dword [rdi], 0
    cmp     r12d, 1
    jle     .kmd
    mov     ecx, 1                    ; i
    xor     edx, edx                  ; j
.km:
    cmp     ecx, r12d
    jge     .kmd
.wl:
    test    edx, edx
    jz      .wx
    movsxd  rax, ecx
    movzx   eax, byte [rbx + rax]
    movsxd  r8, edx
    movzx   r8d, byte [rbx + r8]
    cmp     eax, r8d
    je      .wx
    movsxd  rax, edx
    dec     eax
    mov     edx, [rdi + rax*4]
    jmp     .wl
.wx:
    movsxd  rax, ecx
    movzx   eax, byte [rbx + rax]
    movsxd  r8, edx
    movzx   r8d, byte [rbx + r8]
    cmp     eax, r8d
    jne     .noi
    inc     edx
.noi:
    movsxd  rax, ecx
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .km
.kmd:
    mov     eax, r12d
    test    eax, eax
    jz      .zero
    dec     eax
    movsxd  rax, eax
    lea     rdi, [rel nx92]
    mov     ecx, [rdi + rax*4]
    jmp     .copy
.zero:
    xor     ecx, ecx
.copy:
    lea     rsi, [rel ob92]
    xor     edx, edx
.cp:
    cmp     edx, ecx
    jge     .cpd
    movsxd  rax, edx
    mov     r8b, [rbx + rax]
    mov     [rsi + rax], r8b
    inc     edx
    jmp     .cp
.cpd:
    movsxd  rax, ecx
    mov     byte [rsi + rax], 0
    mov     rax, rsi
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
