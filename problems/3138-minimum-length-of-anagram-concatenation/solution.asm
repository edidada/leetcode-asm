; LeetCode 3138. Minimum Length of Anagram Concatenation
; int minAnagramLength(char *s)
; s 由若干长度相同的字符串（互为变位词）拼接而成。
; 枚举长度 L（必须整除 n），依次比较每个长度为 L 的块的字符计数。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
anag_cnt0:
    resd 26
anag_cnt:
    resd 26

section .text
global minAnagramLength
minAnagramLength:
    xor     r8d, r8d                ; n = strlen(s)
.len:
    cmp     byte [rdi + r8], 0
    je      .len_done
    inc     r8d
    jmp     .len
.len_done:
    mov     r9d, 1                  ; L = 1
.L:
    cmp     r9d, r8d
    jg      .return_n
    mov     eax, r8d
    xor     edx, edx
    div     r9d
    test    edx, edx                ; n % L == 0 ?
    jnz     .nextL
    lea     r10, [rel anag_cnt0]
    lea     r11, [rel anag_cnt]
    xor     ecx, ecx
.c0:
    cmp     ecx, 26
    jge     .count_first
    mov     dword [r10 + rcx*4], 0
    inc     ecx
    jmp     .c0
.count_first:
    xor     ecx, ecx
.cf:
    cmp     ecx, r9d
    jge     .blocks_init
    movzx   eax, byte [rdi + rcx]
    sub     eax, 'a'
    inc     dword [r10 + rax*4]
    inc     ecx
    jmp     .cf
.blocks_init:
    mov     edx, r9d                ; 当前块起点
.block:
    cmp     edx, r8d
    jge     .found
    xor     ecx, ecx
.cc:
    cmp     ecx, 26
    jge     .count_block
    mov     dword [r11 + rcx*4], 0
    inc     ecx
    jmp     .cc
.count_block:
    xor     ecx, ecx
.cb:
    cmp     ecx, r9d
    jge     .compare
    lea     eax, [rdx + rcx]
    movzx   eax, byte [rdi + rax]
    sub     eax, 'a'
    inc     dword [r11 + rax*4]
    inc     ecx
    jmp     .cb
.compare:
    xor     ecx, ecx
.cmp_loop:
    cmp     ecx, 26
    jge     .block_ok
    mov     eax, dword [r10 + rcx*4]
    cmp     eax, dword [r11 + rcx*4]
    jne     .nextL
    inc     ecx
    jmp     .cmp_loop
.block_ok:
    add     edx, r9d
    jmp     .block
.found:
    mov     eax, r9d
    ret
.nextL:
    inc     r9d
    jmp     .L
.return_n:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
