; LeetCode 3489. Zero Array Transformation IV
; int minZeroArray(int* nums, int numsSize, int** queries, int queriesSize, int* queriesColSize)
;
default rel

section .bss
align 8
bs9:    resq 1800

section .text
global minZeroArray
minZeroArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 96
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     [rsp+8], ecx
    mov     [rsp+16], r8
    xor     r15d, r15d
    xor     ecx, ecx
.mx:
    cmp     ecx, r13d
    jge     .mxd
    movsxd  rax, ecx
    mov     eax, [r12 + rax*4]
    cmp     eax, r15d
    jle     .mxn
    mov     r15d, eax
.mxn:
    inc     ecx
    jmp     .mx
.mxd:
    mov     eax, r15d
    shr     eax, 6
    inc     eax
    mov     [rsp+24], eax
    lea     rbx, [rel bs9]
    mov     ecx, r13d
    imul    ecx, eax
    shl     ecx, 3
    mov     rdi, rbx
    xor     eax, eax
.zc:
    test    ecx, ecx
    jz      .zcd
    mov     byte [rdi], 0
    inc     rdi
    dec     ecx
    jmp     .zc
.zcd:
    xor     ecx, ecx
    mov     eax, [rsp+24]
.setb:
    cmp     ecx, r13d
    jge     .setbd
    mov     edx, ecx
    imul    edx, eax
    movsxd  rdx, edx
    mov     qword [rbx + rdx*8], 1
    inc     ecx
    jmp     .setb
.setbd:
    mov     dword [rsp+40], 1
    xor     r8d, r8d
.chk0:
    cmp     r8d, r13d
    jge     .chk0d
    movsxd  rax, r8d
    mov     eax, [r12 + rax*4]
    test    eax, eax
    jnz     .failz
    inc     r8d
    jmp     .chk0
.failz:
    mov     dword [rsp+40], 0
.chk0d:
    cmp     dword [rsp+40], 0
    je      .go
    xor     eax, eax
    jmp     .fin
.go:
    mov     dword [rsp+48], 1
.kl:
    mov     eax, [rsp+48]
    cmp     eax, [rsp+8]
    jg      .kd
    dec     eax
    cdqe
    mov     rax, [r14 + rax*8]
    mov     ecx, [rax]
    mov     edx, [rax + 4]
    mov     eax, [rax + 8]
    mov     [rsp+56], ecx
    mov     [rsp+64], edx
    mov     [rsp+72], eax
.il:
    mov     ecx, [rsp+56]
    cmp     ecx, [rsp+64]
    jg      .id
    mov     eax, ecx
    imul    eax, dword [rsp+24]
    mov     [rsp+80], eax
    mov     r9d, [rsp+24]
    dec     r9d
.sh:
    test    r9d, r9d
    js      .shd
    mov     eax, [rsp+80]
    add     eax, r9d
    cdqe
    mov     r10, [rbx + rax*8]
    mov     r11, r10
    mov     ecx, [rsp+72]
    shl     r11, cl
    test    r9d, r9d
    jz      .nose
    mov     eax, [rsp+80]
    add     eax, r9d
    dec     eax
    cdqe
    mov     rax, [rbx + rax*8]
    mov     ecx, 64
    sub     ecx, [rsp+72]
    shr     rax, cl
    or      r11, rax
.nose:
    mov     eax, [rsp+80]
    add     eax, r9d
    cdqe
    or      [rbx + rax*8], r11
    dec     r9d
    jmp     .sh
.shd:
    inc     dword [rsp+56]
    jmp     .il
.id:
    xor     r9d, r9d
.ck:
    cmp     r9d, r13d
    jge     .ckd
    movsxd  rax, r9d
    mov     eax, [r12 + rax*4]
    cmp     eax, r15d
    jg      .ckn
    mov     edx, eax
    shr     eax, 6
    and     edx, 63
    mov     ecx, r9d
    imul    ecx, dword [rsp+24]
    add     ecx, eax
    movsxd  rcx, ecx
    mov     r10, [rbx + rcx*8]
    mov     ecx, edx
    shr     r10, cl
    test    r10b, 1
    jz      .ckn2
.ckn:
    inc     r9d
    jmp     .ck
.ckn2:
    jmp     .nextk
.ckd:
    mov     eax, [rsp+48]
    jmp     .fin
.nextk:
    inc     dword [rsp+48]
    jmp     .kl
.kd:
    mov     eax, -1
.fin:
    add     rsp, 96
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
