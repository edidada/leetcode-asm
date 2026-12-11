; LeetCode 2531. Make Number of Distinct Characters Equal
; bool isItPossible(char* word1, char* word2)
;
; 统计两串每个字母的出现次数，枚举交换的字母对，检查交换后去重字符数是否相等。

section .bss
c1: resd 32
c2: resd 32

section .text
global isItPossible
isItPossible:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12, rsi
    lea     r8, [rel c1]
    xor     ecx, ecx
.z:
    cmp     ecx, 64
    jge     .zd
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    ; 统计 word1
    xor     ecx, ecx
.s1:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .s1d
    sub     eax, 97
    movsxd  rdx, eax
    inc     dword [r8 + rdx*4]
    inc     ecx
    jmp     .s1
.s1d:
    ; 统计 word2
    lea     r8, [rel c2]
    xor     ecx, ecx
.s2:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .s2d
    sub     eax, 97
    movsxd  rdx, eax
    inc     dword [r8 + rdx*4]
    inc     ecx
    jmp     .s2
.s2d:
    ; 去重个数
    lea     r8, [rel c1]
    lea     r9, [rel c2]
    xor     r10d, r10d              ; d1
    xor     r11d, r11d              ; d2
    xor     ecx, ecx
.dc:
    cmp     ecx, 26
    jge     .dcd
    movsxd  rdx, ecx
    cmp     dword [r8 + rdx*4], 0
    je      .a1
    inc     r10d
.a1:
    cmp     dword [r9 + rdx*4], 0
    je      .a2
    inc     r11d
.a2:
    inc     ecx
    jmp     .dc
.dcd:
    ; 枚举 a in c1, b in c2
    xor     ecx, ecx                ; a
.ea:
    cmp     ecx, 26
    jge     .no
    movsxd  rdx, ecx
    cmp     dword [r8 + rdx*4], 0
    je      .nea
    xor     ebx, ebx                ; b
.eb:
    cmp     ebx, 26
    jge     .nea
    movsxd  rdx, ebx
    cmp     dword [r9 + rdx*4], 0
    je      .neb
    ; n1 = d1 - (cnt1[a]==1) + (cnt1[b]==0)
    mov     eax, r10d
    movsxd  rdx, ecx
    cmp     dword [r8 + rdx*4], 1
    jne     .n1a
    dec     eax
.n1a:
    movsxd  rdx, ebx
    cmp     dword [r8 + rdx*4], 0
    jne     .n1b
    inc     eax
.n1b:
    ; n2 = d2 - (cnt2[b]==1) + (cnt2[a]==0)
    mov     edx, r11d
    movsxd  rsi, ebx
    cmp     dword [r9 + rsi*4], 1
    jne     .n2a
    dec     edx
.n2a:
    movsxd  rsi, ecx
    cmp     dword [r9 + rsi*4], 0
    jne     .n2b
    inc     edx
.n2b:
    cmp     eax, edx
    je      .yes
.neb:
    inc     ebx
    jmp     .eb
.nea:
    inc     ecx
    jmp     .ea
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
