; LeetCode 2223. Sum of Scores of Built Strings
; long long sumScores(char* s)
;
; score(s, i) 就是 s 与 s[i..] 的最长公共前缀长度，即 Z 函数；答案为 Σ z[i]。

section .bss
z23: resd 100005

section .text
global sumScores
sumScores:
    push    rbx
    xor     eax, eax
.sl:
    cmp     byte [rdi + rax], 0
    je      .sld
    inc     eax
    jmp     .sl
.sld:
    mov     r9d, eax                 ; n
    lea     rbx, [rel z23]
    mov     [rbx], r9d               ; z[0] = n
    xor     r8d, r8d                 ; l
    xor     r10d, r10d               ; r
    mov     ecx, 1
.loop:
    cmp     ecx, r9d
    jge     .done
    xor     eax, eax
    cmp     ecx, r10d
    jge     .extend
    mov     edx, r10d
    sub     edx, ecx                 ; r - i
    mov     r11d, ecx
    sub     r11d, r8d
    movsxd  r11, r11d
    mov     r11d, [rbx + r11*4]      ; z[i-l]
    cmp     r11d, edx
    jge     .usei
    mov     eax, r11d
    jmp     .extend
.usei:
    mov     eax, edx
.extend:
    mov     edx, ecx
    add     edx, eax
.cmp:
    cmp     edx, r9d
    jge     .cmpd
    movsxd  r11, eax
    movzx   esi, byte [rdi + r11]
    movsxd  r11, edx
    movzx   r11d, byte [rdi + r11]
    cmp     esi, r11d
    jne     .cmpd
    inc     eax
    inc     edx
    jmp     .cmp
.cmpd:
    movsxd  r11, ecx
    mov     [rbx + r11*4], eax
    mov     edx, ecx
    add     edx, eax
    cmp     edx, r10d
    jle     .nxt
    mov     r8d, ecx
    mov     r10d, edx
.nxt:
    inc     ecx
    jmp     .loop
.done:
    xor     rax, rax
    xor     ecx, ecx
.sum:
    cmp     ecx, r9d
    jge     .sumd
    movsxd  rdx, ecx
    movsxd  r11, dword [rbx + rdx*4]
    add     rax, r11
    inc     ecx
    jmp     .sum
.sumd:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
