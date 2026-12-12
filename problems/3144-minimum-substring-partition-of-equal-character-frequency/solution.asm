; LeetCode 3144. Minimum Substring Partition of Equal Character Frequency
; int minimumSubstringsInPartition(char* s)
;
default rel

section .bss
align 4
d4:     resd 1005

section .text
global minimumSubstringsInPartition
minimumSubstringsInPartition:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 144
    mov     r12, rdi
    xor     eax, eax
.sl:
    cmp     byte [r12 + rax], 0
    je      .sd
    inc     rax
    jmp     .sl
.sd:
    mov     r13, rax
    lea     r15, [rel d4]
    mov     dword [r15], 0
    mov     ecx, 1
.di:
    cmp     ecx, r13d
    jg      .dd
    mov     dword [r15 + rcx*4], 0x3f3f3f3f
    inc     ecx
    jmp     .di
.dd:
    mov     r8, 1
.il:
    cmp     r8, r13
    jg      .id
    xor     ecx, ecx
.clr:
    cmp     ecx, 26
    jge     .clrd
    mov     dword [rsp + rcx*4], 0
    inc     ecx
    jmp     .clr
.clrd:
    mov     r9, r8
    dec     r9
.jl:
    test    r9, r9
    js      .jd
    movzx   eax, byte [r12 + r9]
    sub     eax, 97
    cdqe
    inc     dword [rsp + rax*4]
    mov     r10d, 0x7fffffff
    xor     r11d, r11d
    xor     ecx, ecx
.chk:
    cmp     ecx, 26
    jge     .chkd
    mov     eax, [rsp + rcx*4]
    test    eax, eax
    jz      .c2
    cmp     eax, r10d
    jge     .c1
    mov     r10d, eax
.c1:
    cmp     eax, r11d
    jle     .c2
    mov     r11d, eax
.c2:
    inc     ecx
    jmp     .chk
.chkd:
    cmp     r10d, r11d
    jne     .jn
    mov     eax, [r15 + r9*4]
    cmp     eax, 0x3f3f3f3f
    je      .jn
    inc     eax
    mov     ecx, [r15 + r8*4]
    cmp     eax, ecx
    jge     .jn
    mov     [r15 + r8*4], eax
.jn:
    dec     r9
    jmp     .jl
.jd:
    inc     r8
    jmp     .il
.id:
    mov     eax, [r15 + r13*4]
    cmp     eax, 0x3f3f3f3f
    jne     .fin
    mov     eax, -1
.fin:
    add     rsp, 144
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
