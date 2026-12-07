; LeetCode 2273. Find Resultant Array After Removing Anagrams
; char **removeAnagrams(char **words, int wordsSize, int *returnSize)
; 依次扫描单词，计算字母计数签名。若与上一个保留单词的签名相同，则跳过。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = returnSize

default rel

section .bss
align 8
ra_res: resq 1001
align 4
ra_sig: resd 26
ra_prev: resd 26

section .text
global removeAnagrams
removeAnagrams:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    lea     r10, [rel ra_res]
    lea     r11, [rel ra_sig]
    lea     r9, [rel ra_prev]
    xor     r15d, r15d              ; output count
    xor     ebx, ebx                ; word index
    xor     ebp, ebp                ; has previous signature

.loop:
    cmp     ebx, r13d
    jge     .done
    mov     r8, qword [r12 + rbx*8]

    ; 清空签名
    mov     rdi, r11
    xor     eax, eax
    mov     ecx, 26
    rep stosd

    ; 统计字母
    xor     ecx, ecx
.count:
    movzx   eax, byte [r8 + rcx]
    test    eax, eax
    jz      .count_done
    sub     eax, 'a'
    inc     dword [r11 + rax*4]
    inc     ecx
    jmp     .count
.count_done:
    test    ebp, ebp
    jz      .keep

    ; 与上一个保留单词比较
    xor     ecx, ecx
.compare:
    cmp     ecx, 26
    jge     .skip
    mov     eax, dword [r11 + rcx*4]
    cmp     eax, dword [r9 + rcx*4]
    jne     .keep
    inc     ecx
    jmp     .compare

.keep:
    ; 保存签名
    xor     ecx, ecx
.copy_sig:
    cmp     ecx, 26
    jge     .copied
    mov     eax, dword [r11 + rcx*4]
    mov     dword [r9 + rcx*4], eax
    inc     ecx
    jmp     .copy_sig
.copied:
    mov     qword [r10 + r15*8], r8
    inc     r15d
    mov     ebp, 1
.skip:
    inc     ebx
    jmp     .loop

.done:
    mov     dword [r14], r15d
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
