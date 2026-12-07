; LeetCode 2055. Plates Between Candles
; int *platesBetweenCandles(char *s, int **queries, int queriesSize,
;                           int *queriesColSize, int *returnSize)
; 预处理盘子前缀和、每个位置左右最近的蜡烛，然后 O(1) 回答每个查询。
;
; System V AMD64 ABI:
;   rdi = s, rsi = queries, edx = queriesSize, rcx = queriesColSize, r8 = returnSize

default rel

section .bss
align 4
plates_prefix:
    resd 100005
next_candle:
    resd 100005
prev_candle:
    resd 100005
plates_result:
    resd 100000

section .text
global platesBetweenCandles
platesBetweenCandles:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; s
    mov     r12, rsi                ; queries
    mov     r13d, edx               ; queriesSize
    mov     r14, r8                 ; returnSize

    xor     r15d, r15d
.strlen:
    cmp     byte [rbx + r15], 0
    je      .len_done
    inc     r15d
    jmp     .strlen
.len_done:

    ; plates_prefix[i] = s[0..i-1] 中 '*' 的个数
    lea     r8, [rel plates_prefix]
    mov     dword [r8], 0
    xor     ecx, ecx
    xor     edx, edx
.prefix_loop:
    cmp     ecx, r15d
    jge     .prefix_done
    cmp     byte [rbx + rcx], '*'
    jne     .prefix_store
    inc     edx
.prefix_store:
    lea     eax, [rcx + 1]
    mov     dword [r8 + rax*4], edx
    inc     ecx
    jmp     .prefix_loop
.prefix_done:

    ; next_candle[i]：i 及右侧最近的蜡烛下标，不存在时为 len
    lea     r9, [rel next_candle]
    mov     dword [r9 + r15*4], r15d
    mov     ecx, r15d
    dec     ecx
.next_loop:
    test    ecx, ecx
    js      .next_done
    cmp     byte [rbx + rcx], '|'
    jne     .next_copy
    mov     dword [r9 + rcx*4], ecx
    jmp     .next_next
.next_copy:
    lea     eax, [rcx + 1]
    mov     eax, dword [r9 + rax*4]
    mov     dword [r9 + rcx*4], eax
.next_next:
    dec     ecx
    jmp     .next_loop
.next_done:

    ; prev_candle[i]：i 及左侧最近的蜡烛下标，不存在时为 -1
    lea     r10, [rel prev_candle]
    mov     dword [r10], -1
    xor     ecx, ecx
    mov     edx, -1
.prev_loop:
    cmp     ecx, r15d
    jge     .prev_done
    cmp     byte [rbx + rcx], '|'
    jne     .prev_store
    mov     edx, ecx
.prev_store:
    mov     dword [r10 + rcx*4], edx
    inc     ecx
    jmp     .prev_loop
.prev_done:

    lea     r11, [rel plates_result]
    xor     ecx, ecx
.query_loop:
    cmp     ecx, r13d
    jge     .queries_done
    mov     rax, qword [r12 + rcx*8]
    mov     edi, dword [rax]        ; left
    mov     esi, dword [rax + 4]    ; right
    mov     edx, dword [r9 + rdi*4] ; left candle
    mov     eax, dword [r10 + rsi*4] ; right candle
    xor     esi, esi
    cmp     edx, eax
    jge     .store
    mov     edi, edx
    mov     esi, dword [r8 + rax*4]
    mov     edx, edi
    inc     edx
    sub     esi, dword [r8 + rdx*4]
.store:
    mov     dword [r11 + rcx*4], esi
    inc     ecx
    jmp     .query_loop
.queries_done:
    mov     dword [r14], r13d
    mov     rax, r11
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
