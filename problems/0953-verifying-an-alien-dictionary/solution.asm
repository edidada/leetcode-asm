; LeetCode 953. Verifying an Alien Dictionary
; bool isAlienSorted(char **words, int wordsSize, char *order)
; 先按 order 建 26 个字母的排名表，再逐对比较相邻单词。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = order

default rel

section .bss
al_rank: resb 26

section .text
global isAlienSorted
isAlienSorted:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words
    mov     r13d, esi               ; wordsSize
    lea     rdi, [rel al_rank]
    xor     ecx, ecx
.build:
    cmp     ecx, 26
    jge     .built
    movzx   eax, byte [rdx + rcx]
    sub     eax, 'a'
    mov     [rdi + rax], cl
    inc     ecx
    jmp     .build
.built:
    mov     ebp, 1                  ; i
.outer:
    cmp     ebp, r13d
    jge     .ok
    movsxd  rax, ebp
    mov     rbx, [r12 + rax*8 - 8]  ; prev
    mov     r14, [r12 + rax*8]      ; cur
.cmp:
    movzx   eax, byte [rbx]
    movzx   ecx, byte [r14]
    test    eax, eax
    jz      .next                   ; prev 更短，合法
    test    ecx, ecx
    jz      .bad                    ; cur 更短，不合法
    cmp     eax, ecx
    je      .adv
    sub     eax, 'a'
    sub     ecx, 'a'
    lea     rdi, [rel al_rank]
    movzx   eax, byte [rdi + rax]
    movzx   ecx, byte [rdi + rcx]
    cmp     eax, ecx
    jbe     .next
    jmp     .bad
.adv:
    inc     rbx
    inc     r14
    jmp     .cmp
.next:
    inc     ebp
    jmp     .outer
.ok:
    mov     eax, 1
    jmp     .out
.bad:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits