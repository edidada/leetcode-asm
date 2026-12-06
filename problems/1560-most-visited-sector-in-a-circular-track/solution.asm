; LeetCode 1560. Most Visited Sector in a Circular Track
; int *mostVisited(int n, int *rounds, int roundsSize, int *returnSize)
; 沿环逐段行走并统计每个扇区被访问的次数，最后收集访问次数最多的扇区。
;
; System V AMD64 ABI: edi = n, rsi = rounds, edx = roundsSize, rcx = returnSize

default rel

section .bss
align 4
visit_count:
    resd 101
visit_result:
    resd 101

section .text
global mostVisited
mostVisited:
    lea     r8, [rel visit_count]
    xor     r9d, r9d
.zero:
    cmp     r9d, 101
    jge     .init
    mov     dword [r8 + r9*4], 0
    inc     r9d
    jmp     .zero

.init:
    mov     eax, dword [rsi]
    mov     dword [r8 + rax*4], 1   ; 起点已访问

    xor     r9d, r9d                ; 段下标
.seg:
    mov     eax, edx
    dec     eax
    cmp     r9d, eax
    jge     .find_max
    mov     r10d, dword [rsi + r9*4]
    mov     r11d, dword [rsi + r9*4 + 4]
.walk:
    cmp     r10d, r11d
    je      .seg_next
    inc     r10d
    cmp     r10d, edi
    jle     .mark
    mov     r10d, 1
.mark:
    inc     dword [r8 + r10*4]
    jmp     .walk
.seg_next:
    inc     r9d
    jmp     .seg

.find_max:
    xor     eax, eax                ; 最大次数
    mov     r9d, 1
.max_loop:
    cmp     r9d, edi
    jg      .collect_setup
    mov     r10d, dword [r8 + r9*4]
    cmp     r10d, eax
    jle     .max_next
    mov     eax, r10d
.max_next:
    inc     r9d
    jmp     .max_loop

.collect_setup:
    lea     r11, [rel visit_result]
    xor     r10d, r10d              ; 结果数量
    mov     r9d, 1
.collect:
    cmp     r9d, edi
    jg      .done
    cmp     dword [r8 + r9*4], eax
    jne     .col_next
    mov     dword [r11 + r10*4], r9d
    inc     r10d
.col_next:
    inc     r9d
    jmp     .collect
.done:
    mov     dword [rcx], r10d
    mov     rax, r11
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
