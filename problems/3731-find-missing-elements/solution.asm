; LeetCode 3731. Find Missing Elements
; int* findMissingElements(int* nums, int numsSize, int* returnSize)
;
default rel

section .bss
align 4
mk1:    resd 128
ob1:    resd 128

section .text
global findMissingElements
findMissingElements:
    push    rbx
    push    rbp
    mov     rbx, rdi
    mov     rbp, rdx
    lea     rdi, [rel mk1]
    mov     ecx, 32
    xor     eax, eax
    rep stosd
    mov     r8d, 1000000
    xor     r9d, r9d
    xor     ecx, ecx
.sc:
    cmp     ecx, esi
    jge     .scd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    lea     r10, [rel mk1]
    movsxd  r11, eax
    mov     dword [r10 + r11*4], 1
    cmp     eax, r8d
    jge     .no1
    mov     r8d, eax
.no1:
    cmp     eax, r9d
    jle     .no2
    mov     r9d, eax
.no2:
    inc     ecx
    jmp     .sc
.scd:
    lea     r10, [rel mk1]
    lea     r11, [rel ob1]
    xor     ecx, ecx
.fl:
    cmp     r8d, r9d
    jg      .fld
    movsxd  rax, r8d
    cmp     dword [r10 + rax*4], 0
    jne     .nx
    movsxd  rax, ecx
    mov     [r11 + rax*4], r8d
    inc     ecx
.nx:
    inc     r8d
    jmp     .fl
.fld:
    mov     [rbp], ecx
    lea     rax, [rel ob1]
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
