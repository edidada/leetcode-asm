; LeetCode 2311. Longest Binary Subsequence Less Than or Equal to K
; int longestSubsequence(char *s, int k)
; 从右往左贪心：
; - 每个 '0' 都可以选，选它不会增加二进制数值；
; - 对每个 '1'，若它右边已经选了 zeros + ones 个字符，
;   它的位权是 2^(zeros + ones)。只有该位权不超过剩余 k 时才选它。
; 因为 k <= 1e9 < 2^30，指数超过 30 时直接跳过。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

default rel

section .text
global longestSubsequence
longestSubsequence:
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len

.len_done:
    mov     esi, esi                    ; 零扩展 k
    xor     r8d, r8d                    ; 已选 0 的个数
    xor     r9d, r9d                    ; 已选 1 的个数
    mov     r10d, ecx
    dec     r10d                        ; i = n - 1

.loop:
    test    r10d, r10d
    js      .done
    cmp     byte [rdi + r10], '0'
    jne     .one
    inc     r8d
    jmp     .next

.one:
    mov     eax, r8d
    add     eax, r9d                    ; 右边已选字符数
    cmp     eax, 30
    ja      .next                       ; 位权必然大于 k
    mov     r11, 1
    mov     cl, al
    shl     r11, cl                     ; weight = 2^(zeros + ones)
    cmp     r11, rsi
    ja      .next
    sub     rsi, r11
    inc     r9d

.next:
    dec     r10d
    jmp     .loop

.done:
    mov     eax, r8d
    add     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
