; LeetCode 299. Bulls and Cows
; char *getHint(char *secret, char *guess)
;
; 一次遍历统计 bulls，并对非 bull 位置累计两串数字频次，cows = Σ min(频次)。

default rel

section .bss
buf299:  resb 32
freq299: resd 20

section .text

global getHint
getHint:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    xor     r14d, r14d
    xor     r15d, r15d
    lea     rdi, [freq299]
    xor     eax, eax
    mov     ecx, 10
    rep stosq
    xor     ebx, ebx
.loop:
    movzx   eax, byte [r12 + rbx]
    test    al, al
    jz      .done
    movzx   edx, byte [r13 + rbx]
    cmp     eax, edx
    jne     .diff
    inc     r14d
    jmp     .next
.diff:
    lea     rcx, [freq299]
    sub     eax, 48
    inc     dword [rcx + rax*4]
    mov     eax, edx
    sub     eax, 48
    inc     dword [rcx + rax*4 + 40]
.next:
    inc     ebx
    jmp     .loop
.done:
    xor     ebx, ebx
.cnt:
    cmp     ebx, 10
    jge     .fmt
    lea     rcx, [freq299]
    mov     eax, [rcx + rbx*4]
    mov     edx, [rcx + rbx*4 + 40]
    cmp     eax, edx
    jle     .c1
    mov     eax, edx
.c1:
    add     r15d, eax
    inc     ebx
    jmp     .cnt
.fmt:
    lea     rdi, [buf299]
    mov     eax, r14d
    call    .putnum
    mov     byte [rdi], 65
    inc     rdi
    mov     eax, r15d
    call    .putnum
    mov     byte [rdi], 66
    inc     rdi
    mov     byte [rdi], 0
    lea     rax, [buf299]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.putnum:
    mov     r9d, 10
    xor     ecx, ecx
.p1:
    xor     edx, edx
    div     r9d
    add     dl, 48
    push    rdx
    inc     ecx
    test    eax, eax
    jnz     .p1
.p2:
    pop     rdx
    mov     [rdi], dl
    inc     rdi
    dec     ecx
    jnz     .p2
    ret
