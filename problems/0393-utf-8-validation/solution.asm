; LeetCode 393. UTF-8 Validation
; bool validUtf8(int *data, int dataSize)
;
; 按首字节判断后续需要几个 10xxxxxx 字节，逐个校验。

default rel

section .text

global validUtf8
validUtf8:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi
    mov     r13d, esi
    xor     ebx, ebx
.loop:
    cmp     ebx, r13d
    jge     .yes
    movsxd  rax, ebx
    mov     ecx, [r12 + rax*4]
    cmp     ecx, 0xff
    jg      .no
    cmp     ecx, 0x80
    jl      .one
    mov     edx, ecx
    and     edx, 0xe0
    cmp     edx, 0xc0
    jne     .try3
    mov     r8d, 1
    jmp     .cont
.try3:
    mov     edx, ecx
    and     edx, 0xf0
    cmp     edx, 0xe0
    jne     .try4
    mov     r8d, 2
    jmp     .cont
.try4:
    mov     edx, ecx
    and     edx, 0xf8
    cmp     edx, 0xf0
    jne     .no
    mov     r8d, 3
.cont:
    lea     edx, [rbx + r8]
    cmp     edx, r13d
    jge     .no
    mov     r9d, 1
.cl:
    cmp     r9d, r8d
    jg      .cl_done
    lea     edx, [rbx + r9]
    movsxd  rdx, edx
    mov     ecx, [r12 + rdx*4]
    and     ecx, 0xc0
    cmp     ecx, 0x80
    jne     .no
    inc     r9d
    jmp     .cl
.cl_done:
    add     ebx, r8d
.one:
    inc     ebx
    jmp     .loop
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r13
    pop     r12
    pop     rbx
    ret