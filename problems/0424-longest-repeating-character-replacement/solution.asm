; LeetCode 424. Longest Repeating Character Replacement
; int characterReplacement(char *s, int k)
;
; 滑动窗口 + 窗口内字符计数；当「窗口长度 - 最大频次 > k」时收缩左边界。

default rel

section .bss
align 4
cnt424: resd 26

section .text

global characterReplacement
characterReplacement:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi

    lea     rdi, [rel cnt424]
    xor     ecx, ecx
.z:
    cmp     ecx, 26
    jge     .z_done
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .z
.z_done:
    xor     ebx, ebx          ; l
    xor     ebp, ebp          ; maxf
    xor     r14d, r14d        ; best
    xor     r15d, r15d        ; r
.loop:
    movsx   eax, byte [r12 + r15]
    test    eax, eax
    jz      .done
    sub     eax, 'A'
    movsxd  rax, eax
    inc     dword [rdi + rax*4]
    mov     edx, [rdi + rax*4]
    cmp     edx, ebp
    jle     .shrink
    mov     ebp, edx
.shrink:
    mov     eax, r15d
    sub     eax, ebx
    inc     eax
    sub     eax, ebp
    cmp     eax, r13d
    jle     .grow
    movsx   eax, byte [r12 + rbx]
    sub     eax, 'A'
    movsxd  rax, eax
    dec     dword [rdi + rax*4]
    inc     ebx
    jmp     .shrink
.grow:
    mov     eax, r15d
    sub     eax, ebx
    inc     eax
    cmp     eax, r14d
    jle     .next
    mov     r14d, eax
.next:
    inc     r15d
    jmp     .loop
.done:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret