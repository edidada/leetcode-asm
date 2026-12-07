; LeetCode 97. Interleaving String
; int isInterleave(char *s1, char *s2, char *s3)
; 一维滚动布尔 DP。
;
; System V AMD64 ABI: rdi = s1, rsi = s2, rdx = s3

default rel

section .bss
align 4
il_prev:
    resd 256
il_cur:
    resd 256

section .text
global isInterleave
isInterleave:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    xor     r15d, r15d
.l1:
    cmp     byte [r12 + r15], 0
    je      .l1_done
    inc     r15d
    jmp     .l1
.l1_done:
    xor     ebx, ebx
.l2:
    cmp     byte [r13 + rbx], 0
    je      .l2_done
    inc     ebx
    jmp     .l2
.l2_done:
    xor     ecx, ecx
.l3:
    cmp     byte [r14 + rcx], 0
    je      .l3_done
    inc     ecx
    jmp     .l3
.l3_done:
    mov     eax, r15d
    add     eax, ebx
    cmp     eax, ecx
    jne     .fail
    lea     r8, [rel il_prev]
    lea     r9, [rel il_cur]
    mov     dword [r8], 1
    mov     ecx, 1
.row0:
    cmp     ecx, ebx
    jge     .rows
    mov     eax, dword [r8 + rcx * 4 - 4]
    mov     edx, ecx
    dec     edx
    movzx   r10d, byte [r13 + rdx]
    cmp     r10b, byte [r14 + rdx]
    jne     .row0_zero
    test    eax, eax
    jz      .row0_zero
    mov     dword [r8 + rcx * 4], 1
    jmp     .row0_next
.row0_zero:
    mov     dword [r8 + rcx * 4], 0
.row0_next:
    inc     ecx
    jmp     .row0
.rows:
    mov     ecx, 1
.i:
    cmp     ecx, r15d
    jg      .finish
    mov     edx, ecx
    dec     edx
    mov     eax, dword [r8]
    movzx   r10d, byte [r12 + rdx]
    cmp     r10b, byte [r14 + rdx]
    jne     .i_zero
    test    eax, eax
    jz      .i_zero
    mov     dword [r9], 1
    jmp     .j_setup
.i_zero:
    mov     dword [r9], 0
.j_setup:
    mov     r11d, 1
.j:
    cmp     r11d, ebx
    jg      .swap
    mov     edx, ecx
    add     edx, r11d
    dec     edx
    mov     eax, dword [r9 + r11 * 4 - 4]
    movzx   r10d, byte [r13 + r11 * 4 - 4]
    cmp     r10b, byte [r14 + rdx]
    jne     .try_up
    test    eax, eax
    jnz     .set_one
.try_up:
    mov     eax, dword [r8 + r11 * 4]
    mov     edx, ecx
    dec     edx
    add     edx, r11d
    movzx   r10d, byte [r12 + rdx]
    cmp     r10b, byte [r14 + rdx]
    jne     .set_zero
    test    eax, eax
    jz      .set_zero
.set_one:
    mov     dword [r9 + r11 * 4], 1
    jmp     .j_next
.set_zero:
    mov     dword [r9 + r11 * 4], 0
.j_next:
    inc     r11d
    jmp     .j
.swap:
    mov     rax, r8
    mov     r8, r9
    mov     r9, rax
    inc     ecx
    jmp     .i
.finish:
    mov     eax, dword [r8 + rbx * 4]
    jmp     .out
.fail:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
