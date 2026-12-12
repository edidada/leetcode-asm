; LeetCode 748. Shortest Completing Word
; char *shortestCompletingWord(char *licensePlate, char **words, int wordsSize)
; 统计牌照里的字母需求（忽略大小写与非字母），再逐个单词检查是否覆盖需求，
; 记录长度最短者（同长度保留先出现的）。
;
; System V AMD64 ABI: rdi = licensePlate, rsi = words, edx = wordsSize

default rel

section .bss
align 4
sc_need: resb 26
sc_cnt:  resb 26

section .text
global shortestCompletingWord
shortestCompletingWord:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rsi                ; words
    mov     r13d, edx               ; wordsSize
    mov     rsi, rdi                ; 牌照字符串
    lea     rdi, [rel sc_need]
    xor     eax, eax
    mov     ecx, 26
    rep     stosb

    ; 统计牌照需求
.plate:
    movzx   eax, byte [rsi]
    test    eax, eax
    jz      .plated
    cmp     eax, 'A'
    jb      .pnext
    cmp     eax, 'Z'
    jbe     .plower
    cmp     eax, 'a'
    jb      .pnext
    cmp     eax, 'z'
    ja      .pnext
    jmp     .pstore
.plower:
    add     eax, 32
.pstore:
    sub     eax, 'a'
    lea     rdi, [rel sc_need]
    inc     byte [rdi + rax]
.pnext:
    inc     rsi
    jmp     .plate
.plated:
    xor     r15, r15                ; 最优单词指针
    mov     ebp, 0x7fffffff         ; 最优长度
    xor     ebx, ebx                ; i
.outer:
    cmp     ebx, r13d
    jge     .done
    movsxd  rax, ebx
    mov     r14, [r12 + rax*8]      ; 当前单词
    lea     rdi, [rel sc_cnt]
    xor     eax, eax
    mov     ecx, 26
    rep     stosb
    mov     rsi, r14
    xor     r8d, r8d                ; 长度
.count:
    movzx   eax, byte [rsi]
    test    eax, eax
    jz      .check
    sub     eax, 'a'
    lea     rdi, [rel sc_cnt]
    inc     byte [rdi + rax]
    inc     r8d
    inc     rsi
    jmp     .count
.check:
    lea     rsi, [rel sc_need]
    lea     rdi, [rel sc_cnt]
    xor     ecx, ecx
.cmp:
    cmp     ecx, 26
    jge     .ok
    movzx   eax, byte [rsi + rcx]
    cmp     al, [rdi + rcx]
    ja      .next
    inc     ecx
    jmp     .cmp
.ok:
    cmp     r8d, ebp
    jge     .next
    mov     ebp, r8d
    mov     r15, r14
.next:
    inc     ebx
    jmp     .outer
.done:
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits