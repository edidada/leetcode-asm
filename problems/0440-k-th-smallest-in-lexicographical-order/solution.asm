; LeetCode 440. K-th Smallest in Lexicographical Order
; int findKthNumber(int n, int k)
; 以 cur 为根的字典树子树大小 count(cur)，按 k 决定下探 (cur*10) 或右移 (cur+1)。
;
; System V AMD64 ABI: edi = n, esi = k

default rel

section .text
global findKthNumber
findKthNumber:
    mov     edi, edi            ; 清零高 32 位
    mov     esi, esi
    mov     r8, 1               ; cur
    dec     rsi                 ; 还需跨过 k-1 个
.loop:
    test    rsi, rsi
    jle     .done
    xor     r9, r9              ; c = 0
    mov     r10, r8             ; lo = cur
    mov     r11, r8             ; hi = cur
.cnt:
    cmp     r10, rdi
    jg      .cnt_done
    mov     rax, r11
    cmp     rax, rdi
    jle     .no_min
    mov     rax, rdi
.no_min:
    sub     rax, r10
    inc     rax
    add     r9, rax
    imul    r10, r10, 10
    imul    r11, r11, 10
    add     r11, 9
    jmp     .cnt
.cnt_done:
    cmp     r9, rsi
    jg      .descend
    inc     r8
    sub     rsi, r9
    jmp     .loop
.descend:
    imul    r8, r8, 10
    dec     rsi
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits