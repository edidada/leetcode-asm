; LeetCode 4000. Largest Integer With Given Digit Sum
; int largestInteger(int n, int s)
; 位数不超过 n、数位和固定为 s：从高位开始尽量填 9，余量填在后面。
;
; System V AMD64 ABI: edi = n, esi = s

default rel

section .text
global largestInteger
largestInteger:
    cmp     edi, 0
    jge     .check
    mov     eax, -1
    ret
.check:
    mov     eax, edi
    imul    eax, eax, 9
    cmp     esi, eax
    jg      .none
    test    esi, esi
    jnz     .build
    xor     eax, eax                ; 数位和为 0 时答案为 0
    ret
.build:
    xor     eax, eax                ; 数值
    xor     ecx, ecx
.pos:
    cmp     ecx, edi
    jge     .done
    mov     edx, 9
    cmp     esi, edx
    jge     .take
    mov     edx, esi
.take:
    imul    eax, eax, 10
    add     eax, edx
    sub     esi, edx
    inc     ecx
    jmp     .pos
.done:
    ret
.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits