; LeetCode 72. Edit Distance
; int editDistance(char *word1, char *word2)
; 一维滚动 DP。
;
; System V AMD64 ABI

default rel

section .bss
align 4
ed_prev:
    resd 256
ed_cur:
    resd 256

section .text
global editDistance
editDistance:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    xor     r14d, r14d
.l1:
    cmp     byte [r12 + r14], 0
    je      .l1_done
    inc     r14d
    jmp     .l1
.l1_done:
    xor     r15d, r15d
.l2:
    cmp     byte [r13 + r15], 0
    je      .l2_done
    inc     r15d
    jmp     .l2
.l2_done:
    test    r14d, r14d
    jz      .only_w2
    lea     r8, [rel ed_prev]
    lea     r9, [rel ed_cur]
    xor     ecx, ecx
.init:
    cmp     ecx, r15d
    jg      .init_done
    mov     dword [r8 + rcx * 4], ecx
    inc     ecx
    jmp     .init
.init_done:
    mov     ecx, 1
.i:
    cmp     ecx, r14d
    jg      .finish
    mov     dword [r9], ecx
    mov     r10d, 1
.j:
    cmp     r10d, r15d
    jg      .swap
    mov     eax, ecx
    dec     eax
    movzx   ebx, byte [r12 + rax]
    mov     edx, r10d
    dec     edx
    movzx   edi, byte [r13 + rdx]
    mov     r11d, dword [r8 + rdx * 4]
    cmp     ebx, edi
    je      .min2
    inc     r11d
.min2:
    mov     eax, dword [r8 + r10 * 4]
    inc     eax
    cmp     eax, r11d
    jge     .min3
    mov     r11d, eax
.min3:
    mov     eax, r10d
    dec     eax
    mov     eax, dword [r9 + rax * 4]
    inc     eax
    cmp     eax, r11d
    jge     .store
    mov     r11d, eax
.store:
    mov     dword [r9 + r10 * 4], r11d
    inc     r10d
    jmp     .j
.swap:
    mov     rax, r8
    mov     r8, r9
    mov     r9, rax
    inc     ecx
    jmp     .i
.finish:
    mov     eax, dword [r9 + r15 * 4]
    jmp     .out
.only_w2:
    mov     eax, r15d
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
