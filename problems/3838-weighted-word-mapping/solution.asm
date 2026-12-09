; LeetCode 3838. Weighted Word Mapping
; char *mapWordWeights(char **words, int wordsSize, int *weights, int weightsSize)
; 每个词的权重 = 各字母权重之和，对 26 取模后按逆序字母表映射（0 -> 'z'）。
;
; System V AMD64 ABI: rdi = words, esi = n, rdx = weights, ecx = weightsSize

default rel

section .rodata
ww_z:    db "z", 0

section .bss
align 8
ww_buf:  resb 10005

section .text
global mapWordWeights
mapWordWeights:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words
    mov     r13d, esi               ; n
    mov     r14, rdx                ; weights
    lea     rbx, [rel ww_buf]
    mov     ebp, 26                 ; 基数
    xor     r15d, r15d              ; 词下标

.word:
    cmp     r15d, r13d
    jge     .done
    movsxd  rax, r15d
    mov     rsi, [r12 + rax*8]      ; word
    xor     r8d, r8d                ; 权重和
    xor     ecx, ecx
.letter:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .map
    sub     eax, 'a'
    movsxd  rdx, eax
    add     r8d, [r14 + rdx*4]
    inc     ecx
    jmp     .letter
.map:
    mov     eax, r8d
    xor     edx, edx
    div     ebp                     ; edx = sum % 26
    mov     eax, 25
    sub     eax, edx                ; 逆序字母偏移
    add     eax, 'a'
    movsxd  rdx, r15d
    mov     [rbx + rdx], al
    inc     r15d
    jmp     .word
.done:
    movsxd  rax, r13d
    mov     byte [rbx + rax], 0
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits