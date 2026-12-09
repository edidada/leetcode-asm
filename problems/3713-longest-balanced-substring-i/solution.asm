; LeetCode 3713. Longest Balanced Substring I
; int longestBalanced(char *s)
; n <= 1000，枚举所有子串，用 26 个计数器判断「每个出现的字符次数相同」。
;
; System V AMD64 ABI: rdi = s，长度在函数内部由 strlen 求出

default rel

section .bss
align 4
letters:    resd 26

section .text
global longestBalanced
longestBalanced:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    xor     r13d, r13d              ; n
.len:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:
    lea     r11, [rel letters]
    xor     r10d, r10d              ; best
    xor     ebx, ebx                ; l

.loop_l:
    cmp     ebx, r13d
    jge     .done
    xor     ecx, ecx
.clr:
    cmp     ecx, 26
    jge     .start_r
    mov     dword [r11 + rcx*4], 0
    inc     ecx
    jmp     .clr

.start_r:
    mov     r14d, ebx               ; r
.rloop:
    cmp     r14d, r13d
    jge     .next_l
    movzx   eax, byte [r12 + r14]
    sub     eax, 97
    cdqe
    inc     dword [r11 + rax*4]

    xor     r8d, r8d                ; min
    xor     r9d, r9d                ; max
    xor     edx, edx
    xor     edi, edi                ; 是否已见到非零计数
.chk:
    cmp     edx, 26
    jge     .chk_done
    mov     eax, dword [r11 + rdx*4]
    test    eax, eax
    jz      .chk_next
    test    edi, edi
    jnz     .have
    mov     r8d, eax
    mov     r9d, eax
    mov     edi, 1
    jmp     .chk_next
.have:
    cmp     eax, r8d
    jge     .no_min
    mov     r8d, eax
.no_min:
    cmp     eax, r9d
    jle     .chk_next
    mov     r9d, eax
.chk_next:
    inc     edx
    jmp     .chk

.chk_done:
    cmp     r8d, r9d
    jne     .r_next
    mov     eax, r14d
    sub     eax, ebx
    inc     eax
    cmp     eax, r10d
    jle     .r_next
    mov     r10d, eax
.r_next:
    inc     r14d
    jmp     .rloop

.next_l:
    inc     ebx
    jmp     .loop_l

.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
