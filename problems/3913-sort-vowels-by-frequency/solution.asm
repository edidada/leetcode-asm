; LeetCode 3913. Sort Vowels by Frequency
; char *sortVowels(char *s)
; 统计 5 个元音的频次与首次出现位置，按 (频次降序, 首次位置升序) 生成字符序列，
; 再把序列依次填回原串的元音位置。
;
; System V AMD64 ABI: rdi = s

default rel

section .rodata
sv_vowels:  db "aeiou"

section .bss
align 8
sv_cnt:     resd 5
sv_first:   resd 5
sv_seq:     resb 100005

section .text
global sortVowels
sortVowels:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    lea     r13, [rel sv_cnt]
    lea     r14, [rel sv_first]
    xor     ecx, ecx
.init:
    cmp     ecx, 5
    jge     .scan
    mov     dword [r13 + rcx*4], 0
    mov     dword [r14 + rcx*4], -1
    inc     ecx
    jmp     .init
.scan:
    xor     ecx, ecx
.walk:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .build
    cmp     eax, 97
    je      .v0
    cmp     eax, 101
    je      .v1
    cmp     eax, 105
    je      .v2
    cmp     eax, 111
    je      .v3
    cmp     eax, 117
    je      .v4
    jmp     .cont
.v0:
    xor     edx, edx
    jmp     .hit
.v1:
    mov     edx, 1
    jmp     .hit
.v2:
    mov     edx, 2
    jmp     .hit
.v3:
    mov     edx, 3
    jmp     .hit
.v4:
    mov     edx, 4
.hit:
    movsxd  rax, edx
    inc     dword [r13 + rax*4]
    cmp     dword [r14 + rax*4], -1
    jne     .cont
    mov     [r14 + rax*4], ecx
.cont:
    inc     ecx
    jmp     .walk
.build:
    lea     rbx, [rel sv_seq]
    xor     r15d, r15d              ; 序列长度
    xor     r8d, r8d                ; 已挑选的元音个数
.pickloop:
    cmp     r8d, 5
    jge     .rewrite
    mov     r9d, -1                 ; 最优下标
    mov     r10d, 0                 ; 最优频次
    mov     r11d, 0x7fffffff        ; 最优首次位置
    xor     ecx, ecx
.pick:
    cmp     ecx, 5
    jge     .pickdone
    movsxd  rax, ecx
    mov     edx, [r13 + rax*4]
    test    edx, edx
    jz      .picknext
    cmp     r10d, edx
    jl      .take
    jg      .picknext
    mov     esi, [r14 + rax*4]
    cmp     esi, r11d
    jge     .picknext
.take:
    mov     r10d, edx
    mov     esi, [r14 + rax*4]
    mov     r11d, esi
    mov     r9d, ecx
.picknext:
    inc     ecx
    jmp     .pick
.pickdone:
    cmp     r9d, 0
    jl      .rewrite
    movsxd  rax, r9d
    mov     edx, [r13 + rax*4]
    mov     dword [r13 + rax*4], 0
    lea     rsi, [rel sv_vowels]
    movzx   eax, byte [rsi + r9]
    xor     ecx, ecx
.app:
    cmp     ecx, edx
    jge     .nextk
    movsxd  rsi, r15d
    mov     [rbx + rsi], al
    inc     r15d
    inc     ecx
    jmp     .app
.nextk:
    inc     r8d
    jmp     .pickloop
.rewrite:
    xor     ecx, ecx
    xor     r8d, r8d                ; 序列游标
.rwalk:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .done
    cmp     eax, 97
    je      .put
    cmp     eax, 101
    je      .put
    cmp     eax, 105
    je      .put
    cmp     eax, 111
    je      .put
    cmp     eax, 117
    jne     .rcont
.put:
    movsxd  rdx, r8d
    movzx   eax, byte [rbx + rdx]
    mov     [r12 + rcx], al
    inc     r8d
.rcont:
    inc     ecx
    jmp     .rwalk
.done:
    mov     rax, r12
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits