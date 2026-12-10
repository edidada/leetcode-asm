; LeetCode 1160. Find Words That Can Be Formed by Characters
; int countCharacters(char** words, int wordsSize, char* chars)
;
; 先统计 chars 里每个字母的可用次数，再逐个单词检查是否够用，
; 够用就把单词长度累加进答案。

section .bss
align 4
fwc_cnt: resd 26
fwc_tmp: resd 26

section .text
global countCharacters
countCharacters:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx

    lea     r14, [rel fwc_cnt]
    mov     ecx, 26
    xor     eax, eax
    mov     rdi, r14
    rep stosd

    mov     rsi, r13
.cl:
    movzx   eax, byte [rsi]
    test    al, al
    je      .cd
    sub     eax, 'a'
    movsxd  rax, eax
    inc     dword [r14 + rax*4]
    inc     rsi
    jmp     .cl
.cd:
    xor     r15d, r15d
    xor     ebp, ebp
.wl:
    cmp     ebp, r12d
    jge     .wd
    lea     r8, [rel fwc_tmp]
    mov     ecx, 26
    xor     eax, eax
    mov     rdi, r8
    rep stosd
    movsxd  rax, ebp
    mov     rsi, [rbx + rax*8]
    xor     r9d, r9d
    xor     r10d, r10d
.ch:
    movzx   eax, byte [rsi]
    test    al, al
    je      .chd
    sub     eax, 'a'
    movsxd  rax, eax
    inc     dword [r8 + rax*4]
    inc     r10d
    inc     rsi
    jmp     .ch
.chd:
    xor     ecx, ecx
.vf:
    cmp     ecx, 26
    jge     .ok
    movsxd  rax, ecx
    mov     edx, [r8 + rax*4]
    cmp     edx, [r14 + rax*4]
    jg      .next
    inc     ecx
    jmp     .vf
.ok:
    add     r15d, r10d
.next:
    inc     ebp
    jmp     .wl
.wd:
    mov     eax, r15d
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits