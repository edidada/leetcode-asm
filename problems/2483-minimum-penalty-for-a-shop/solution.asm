; LeetCode 2483. Minimum Penalty for a Shop
; int bestClosingTime(char *customers)
; 设关门时刻为 j，惩罚 = [0, j) 中 'N' 的数量 + [j, n) 中 'Y' 的数量。
; 从 j = 0 开始向右扫描，维护前缀 N 数与后缀 Y 数，取最小惩罚的最早时刻。
;
; System V AMD64 ABI: rdi = customers, 返回值 eax

default rel

section .text
global bestClosingTime
bestClosingTime:
    xor     eax, eax                ; total Y
    xor     ecx, ecx                ; length
.scan:
    movzx   edx, byte [rdi + rcx]
    test    dl, dl
    jz      .scanned
    cmp     dl, 'Y'
    jne     .scan_next
    inc     eax
.scan_next:
    inc     ecx
    jmp     .scan
.scanned:
    mov     r8d, eax                ; suffix Y
    xor     r9d, r9d                ; prefix N
    xor     r10d, r10d              ; best hour
    mov     r11d, eax               ; best penalty (hour 0)
    xor     esi, esi                ; current hour

.loop:
    mov     edx, r9d
    add     edx, r8d                ; penalty at this hour
    cmp     edx, r11d
    jge     .no_better
    mov     r11d, edx
    mov     r10d, esi
.no_better:
    cmp     esi, ecx
    jge     .done
    movzx   edx, byte [rdi + rsi]
    cmp     dl, 'Y'
    jne     .is_n
    dec     r8d
    jmp     .advance
.is_n:
    inc     r9d
.advance:
    inc     esi
    jmp     .loop

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
