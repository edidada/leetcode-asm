; LeetCode 316. Remove Duplicate Letters
; char *removeDuplicateLetters(char *s)
;
; 单调栈：记录每个字母最后出现位置，扫描时若栈顶字母比当前大且后面还会出现就弹出，
; 保证字典序最小且每个字母只出现一次。

default rel

section .bss
align 4
last316: resd 26
used316: resd 26
stk316:  resb 64
o316:    resb 64

section .text

global removeDuplicateLetters
removeDuplicateLetters:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    lea     r13, [rel last316]
    lea     r14, [rel used316]
    lea     r15, [rel stk316]
    lea     rbp, [rel o316]

    xor     ecx, ecx
.zinit:
    cmp     ecx, 26
    jge     .zinit_done
    mov     dword [r13 + rcx*4], -1
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .zinit
.zinit_done:
    xor     ecx, ecx
.last:
    movzx   eax, byte [r12 + rcx]
    test    al, al
    jz      .last_done
    sub     eax, 'a'
    mov     [r13 + rax*4], ecx
    inc     ecx
    jmp     .last
.last_done:
    xor     ebx, ebx
    xor     ecx, ecx
.scan:
    movzx   eax, byte [r12 + rcx]
    test    al, al
    jz      .scan_done
    sub     eax, 'a'
    mov     r8d, eax
    cmp     dword [r14 + r8*4], 0
    jne     .s_next
    mov     dword [r14 + r8*4], 1
.pop:
    test    ebx, ebx
    jz      .push
    movzx   eax, byte [r15 + rbx - 1]
    cmp     eax, r8d
    jle     .push
    mov     edx, [r13 + rax*4]
    cmp     edx, ecx
    jle     .push
    mov     dword [r14 + rax*4], 0
    dec     ebx
    jmp     .pop
.push:
    mov     [r15 + rbx], r8b
    inc     ebx
.s_next:
    inc     ecx
    jmp     .scan
.scan_done:
    xor     ecx, ecx
.out:
    cmp     ecx, ebx
    jge     .out_done
    mov     al, [r15 + rcx]
    add     al, 'a'
    mov     [rbp + rcx], al
    inc     ecx
    jmp     .out
.out_done:
    mov     byte [rbp + rbx], 0
    mov     rax, rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret