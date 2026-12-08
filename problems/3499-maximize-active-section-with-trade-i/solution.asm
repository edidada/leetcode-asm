; LeetCode 3499. Maximize Active Section with Trade I
; int maxActiveSectionsAfterTrade(char *s)
; 一次交换等价于把某个 1 段两侧的两个 0 段合并成 1，净增益为两段 0 的长度和。
; 统计总 1 数，再扫描所有相邻的 0 段对，取最大增益。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global maxActiveSectionsAfterTrade
maxActiveSectionsAfterTrade:
    xor     eax, eax                ; 总 1 数
    xor     r8d, r8d                ; 最大增益
    mov     r9d, -1                 ; 前一个 0 段长度（-1 表示不存在）
    xor     ecx, ecx                ; i
.outer:
    cmp     byte [rdi + rcx], 0
    je      .done
    mov     edx, ecx                ; j = i
.run:
    cmp     byte [rdi + rdx], 0
    je      .run_end
    mov     r10b, [rdi + rdx]
    cmp     r10b, [rdi + rcx]
    jne     .run_end
    inc     edx
    jmp     .run
.run_end:
    mov     r11d, edx
    sub     r11d, ecx               ; 本段长度
    cmp     byte [rdi + rcx], '1'
    jne     .zero_run
    add     eax, r11d
    jmp     .next
.zero_run:
    cmp     r9d, 0
    jl      .set_prev
    lea     r10d, [r9d + r11d]
    cmp     r10d, r8d
    jle     .set_prev
    mov     r8d, r10d
.set_prev:
    mov     r9d, r11d
.next:
    mov     ecx, edx
    jmp     .outer
.done:
    add     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
