; LeetCode 1663. Smallest String With A Given Numeric Value
; char *getSmallestString(int n, int k)
; 先全部填 'a'，剩余 k-n 从末尾尽量填 'z'，最后一个非 'z' 位置填
; 'a' + 剩余值，得到字典序最小的字符串。
;
; System V AMD64 ABI: edi = n, esi = k, 返回值 rax

default rel

section .bss
smallest_string_buf:
    resb 100002

section .text
global getSmallestString
getSmallestString:
    lea     r8, [rel smallest_string_buf]

    xor     ecx, ecx
.fill:
    cmp     ecx, edi
    jge     .fill_done
    mov     byte [r8 + rcx], 'a'
    inc     ecx
    jmp     .fill

.fill_done:
    mov     byte [r8 + rcx], 0      ; ecx == n
    sub     esi, edi                ; 剩余可分配的值
    mov     ecx, edi
    dec     ecx                     ; 从末尾开始

.zloop:
    cmp     esi, 25
    jl      .partial
    mov     byte [r8 + rcx], 'z'
    sub     esi, 25
    dec     ecx
    jmp     .zloop

.partial:
    test    esi, esi
    jle     .done
    mov     eax, esi
    add     eax, 'a'
    mov     byte [r8 + rcx], al

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
