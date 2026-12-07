; LeetCode 3029. Minimum Time to Revert Word to Initial State I
; int minimumTimeToInitialState(char *word, int k)
; 每秒移除前 k 个字符并追加任意 k 个字符。若 t*k >= n 一定可以复原；
; 否则检查剩余后缀 word[t*k..] 是否等于 word 的相同长度前缀。
;
; System V AMD64 ABI: rdi = word, esi = k, 返回值 eax

default rel

section .text
global minimumTimeToInitialState
minimumTimeToInitialState:
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    mov     r8d, 1                  ; t

.try:
    mov     eax, r8d
    imul    eax, esi                ; offset = t * k
    cmp     eax, ecx
    jge     .found
    mov     r9d, ecx
    sub     r9d, eax                ; 需要比较的长度
    xor     r10d, r10d
.check:
    cmp     r10d, r9d
    jge     .found
    mov     r11d, eax
    add     r11d, r10d
    mov     dl, byte [rdi + r11]
    cmp     dl, byte [rdi + r10]
    jne     .next_t
    inc     r10d
    jmp     .check

.next_t:
    inc     r8d
    jmp     .try
.found:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
