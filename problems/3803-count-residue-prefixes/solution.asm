; LeetCode 3803. Count Residue Prefixes
; int residuePrefixes(char *s)
; 边扫边统计前缀的不同字符数，若与 (长度 % 3) 相等就计数。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 4
rp_seen:    resd 26

section .text
global residuePrefixes
residuePrefixes:
    lea     r11, [rel rp_seen]
    xor     eax, eax
.clr:
    cmp     eax, 26
    jge     .scan
    mov     dword [r11 + rax*4], 0
    inc     eax
    jmp     .clr
.scan:
    xor     ecx, ecx                ; 前缀长度
    xor     r8d, r8d                ; 不同字符数
    xor     r9d, r9d                ; 答案
.loop:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .fin
    inc     ecx
    sub     eax, 97
    movsxd  rax, eax
    cmp     dword [r11 + rax*4], 0
    jne     .count
    mov     dword [r11 + rax*4], 1
    inc     r8d
.count:
    mov     eax, ecx
    mov     edx, 0
    mov     esi, 3
    div     esi                     ; eax = len / 3, edx = len % 3
    cmp     r8d, edx
    jne     .next
    inc     r9d
.next:
    inc     rdi
    jmp     .loop
.fin:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits