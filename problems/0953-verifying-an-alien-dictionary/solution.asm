; LeetCode 953. Verifying an Alien Dictionary
; bool isAlienSorted(char** words, int wordsSize, char* order)
;
; 按 order 建立字符排名表，然后逐对比较相邻单词。

section .bss
align 1
rank: resb 256

section .text
global isAlienSorted
isAlienSorted:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi           ; words
    mov     r12d, esi          ; n
    lea     r13, [rel rank]

    ; 建排名表
    xor     ecx, ecx
.fill:
    movzx   eax, byte [rdx + rcx]
    test    al, al
    jz      .filld
    mov     [r13 + rax], cl
    inc     ecx
    jmp     .fill
.filld:
    mov     ebp, 1             ; i
.pair:
    cmp     ebp, r12d
    jge     .ok
    mov     eax, ebp
    dec     eax
    movsxd  rax, eax
    mov     rdi, [rbx + rax*8]     ; a
    movsxd  rax, ebp
    mov     rsi, [rbx + rax*8]     ; b
    xor     ecx, ecx
.ch:
    movzx   eax, byte [rdi + rcx]
    movzx   r8d, byte [rsi + rcx]
    test    al, al
    jz      .aend
    test    r8b, r8b
    jz      .bad
    cmp     al, r8b
    je      .same
    movsxd  rax, eax
    movzx   r9d, byte [r13 + rax]
    movsxd  rax, r8d
    movzx   r10d, byte [r13 + rax]
    cmp     r9d, r10d
    jl      .nextpair
    jmp     .bad
.same:
    inc     ecx
    jmp     .ch
.aend:
    jmp     .nextpair
.bad:
    xor     eax, eax
    jmp     .ret
.nextpair:
    inc     ebp
    jmp     .pair
.ok:
    mov     eax, 1
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits