; LeetCode 43. Multiply Strings
; char *multiply(char *num1, char *num2)

default rel

extern malloc

section .bss
align 8
mb_res: resd 512

section .text

global multiply
multiply:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi
    mov     r13, rsi

    xor     r14d, r14d
.len1:
    movsxd  rax, r14d
    cmp     byte [r12 + rax], 0
    je      .len1_done
    inc     r14d
    jmp     .len1
.len1_done:
    xor     r15d, r15d
.len2:
    movsxd  rax, r15d
    cmp     byte [r13 + rax], 0
    je      .len2_done
    inc     r15d
    jmp     .len2
.len2_done:
    lea     rdi, [rel mb_res]
    xor     eax, eax
    mov     ecx, 512
    rep stosd

    mov     r8d, r14d
    dec     r8d
.iloop:
    test    r8d, r8d
    js      .carry
    movsxd  rax, r8d
    movzx   ebx, byte [r12 + rax]
    sub     ebx, 48
    mov     r9d, r15d
    dec     r9d
.jloop:
    test    r9d, r9d
    js      .inext
    movsxd  rax, r9d
    movzx   ecx, byte [r13 + rax]
    sub     ecx, 48
    mov     eax, ebx
    imul    eax, ecx
    mov     edx, r8d
    add     edx, r9d
    inc     edx
    movsxd  rdx, edx
    lea     rsi, [rel mb_res]
    add     [rsi + rdx*4], eax
    dec     r9d
    jmp     .jloop
.inext:
    dec     r8d
    jmp     .iloop

.carry:
    mov     ecx, r14d
    add     ecx, r15d
    dec     ecx
.cl:
    test    ecx, ecx
    jle     .findfirst
    mov     r9d, ecx
    movsxd  rax, r9d
    lea     rsi, [rel mb_res]
    mov     eax, [rsi + rax*4]
    xor     edx, edx
    mov     r10d, 10
    div     r10d
    movsxd  rcx, r9d
    mov     [rsi + rcx*4], edx
    dec     r9d
    movsxd  rcx, r9d
    add     [rsi + rcx*4], eax
    mov     ecx, r9d
    jmp     .cl

.findfirst:
    mov     ecx, r14d
    add     ecx, r15d
    xor     r8d, r8d
.ff:
    cmp     r8d, ecx
    jge     .zero
    lea     rsi, [rel mb_res]
    movsxd  rax, r8d
    cmp     dword [rsi + rax*4], 0
    jne     .build
    inc     r8d
    jmp     .ff
.build:
    mov     r9d, ecx
    sub     r9d, r8d
    mov     [rsp], r8d
    mov     [rsp + 4], r9d
    mov     edi, r9d
    inc     edi
    call    malloc wrt ..plt
    mov     rbx, rax
    mov     r8d, [rsp]
    mov     r9d, [rsp + 4]
    xor     r10d, r10d
.bl:
    cmp     r10d, r9d
    jge     .bl_done
    mov     eax, r8d
    add     eax, r10d
    movsxd  rax, eax
    lea     rsi, [rel mb_res]
    mov     edx, [rsi + rax*4]
    add     edx, 48
    movsxd  rax, r10d
    mov     [rbx + rax], dl
    inc     r10d
    jmp     .bl
.bl_done:
    movsxd  rax, r9d
    mov     byte [rbx + rax], 0
    mov     rax, rbx
    jmp     .out

.zero:
    mov     edi, 2
    call    malloc wrt ..plt
    mov     word [rax], 48

.out:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

