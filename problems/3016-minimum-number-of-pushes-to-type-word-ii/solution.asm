; LeetCode 3016. Minimum Number of Pushes to Type Word II
; int minimumPushes(char *word)
; 统计每个字母出现次数，按次数从大到小排序，前 8 个每个按键代价 1，
; 之后每 8 个代价加 1。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .bss
align 4
mp_freq:
    resd    26

section .text
global minimumPushes
minimumPushes:
    mov     r9, rdi                 ; 保存 word
    lea     rdi, [rel mp_freq]
    xor     eax, eax
    mov     ecx, 26
    rep     stosd                   ; 清零频率表

    lea     rdi, [rel mp_freq]
    xor     ecx, ecx
.count:
    movzx   eax, byte [r9 + rcx]
    test    eax, eax
    jz      .sort
    sub     eax, 'a'
    inc     dword [rdi + rax*4]
    inc     ecx
    jmp     .count

.sort:
    xor     ecx, ecx                ; i
.outer:
    cmp     ecx, 26
    jge     .sum
    mov     edx, ecx                ; 最大值的下标
    lea     eax, [rcx + 1]          ; j
.inner:
    cmp     eax, 26
    jge     .swap
    mov     r8d, dword [rdi + rax*4]
    mov     r9d, dword [rdi + rdx*4]
    cmp     r8d, r9d
    jle     .skip
    mov     edx, eax
.skip:
    inc     eax
    jmp     .inner
.swap:
    mov     r8d, dword [rdi + rcx*4]
    mov     r9d, dword [rdi + rdx*4]
    mov     dword [rdi + rcx*4], r9d
    mov     dword [rdi + rdx*4], r8d
    inc     ecx
    jmp     .outer

.sum:
    xor     eax, eax                ; 答案
    xor     ecx, ecx
.sum_loop:
    cmp     ecx, 26
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    mov     r8d, ecx
    shr     r8d, 3
    inc     r8d                     ; 代价 = i / 8 + 1
    imul    edx, r8d
    add     eax, edx
    inc     ecx
    jmp     .sum_loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
