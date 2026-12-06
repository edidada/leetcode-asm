; LeetCode 2506. Count Pairs Of Similar Strings
; int similarPairs(char **words, int wordsSize)
; 两个字符串相似当且仅当它们去重后的字母集合相同。
; 用 26 位掩码表示每个单词的字母集合，再统计掩码相同的无序对数量。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax

default rel

section .bss
align 4
sp_masks:
    resd 256

section .text
global similarPairs
similarPairs:
    push    rbx

    lea     rbx, [rel sp_masks]
    xor     r9d, r9d                ; 单词下标
.build:
    cmp     r9d, esi
    jge     .compare_init
    mov     r10, [rdi + r9*8]
    xor     r11d, r11d              ; 字母集合掩码
    xor     ecx, ecx
.char:
    movzx   eax, byte [r10 + rcx]
    test    al, al
    jz      .store
    sub     eax, 'a'
    bts     r11d, eax               ; 置位
    inc     ecx
    jmp     .char
.store:
    mov     dword [rbx + r9*4], r11d
    inc     r9d
    jmp     .build

.compare_init:
    xor     r8d, r8d                ; 答案
    xor     r9d, r9d                ; i
.outer:
    cmp     r9d, esi
    jge     .done
    lea     r10d, [r9 + 1]          ; j
.inner:
    cmp     r10d, esi
    jge     .next_i
    mov     eax, dword [rbx + r9*4]
    cmp     eax, dword [rbx + r10*4]
    jne     .next_j
    inc     r8d
.next_j:
    inc     r10d
    jmp     .inner
.next_i:
    inc     r9d
    jmp     .outer
.done:
    mov     eax, r8d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
