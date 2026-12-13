; LeetCode 451. Sort Characters By Frequency
; char *frequencySort(char *s)
; 统计字符频次，反复取频次最大（同频取字符更小）的字符追加到输出。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .text
global frequencySort
frequencySort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    lea     r13, [rel cnt451]
    xor     ecx, ecx
.z:
    mov     dword [r13 + rcx*4], 0
    inc     ecx
    cmp     ecx, 128
    jl      .z
    xor     ebx, ebx
.c:
    movzx   eax, byte [r12 + rbx]
    test    al, al
    jz      .cd
    inc     dword [r13 + rax*4]
    inc     ebx
    jmp     .c
.cd:
    lea     r14, [rel out451]
    xor     r15d, r15d
.loop:
    mov     r8d, -1
    xor     r9d, r9d
    xor     ecx, ecx
.find:
    cmp     ecx, 128
    jge     .findd
    mov     eax, [r13 + rcx*4]
    cmp     eax, r9d
    jle     .fnext
    mov     r9d, eax
    mov     r8d, ecx
.fnext:
    inc     ecx
    jmp     .find
.findd:
    cmp     r8d, -1
    je      .done
    mov     ecx, r9d
.rep:
    mov     [r14 + r15], r8b
    inc     r15d
    dec     ecx
    jnz     .rep
    mov     dword [r13 + r8*4], 0
    jmp     .loop
.done:
    mov     byte [r14 + r15], 0
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
cnt451: resd 128
out451: resb 65536

section .note.GNU-stack noalloc noexec nowrite progbits