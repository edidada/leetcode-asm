; LeetCode 2485. Find the Pivot Integer
; int pivotInteger(int n)
; 需要 1 + 2 + ... + x == x + ... + n，即 x*x == n(n+1)/2。
; 枚举 x，找到平方等于总和的值；不存在则返回 -1。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .text
global pivotInteger
pivotInteger:
    mov     ecx, edi
    lea     eax, [rdi + 1]
    imul    eax, ecx                ; n * (n + 1)
    sar     eax, 1                  ; total = n(n+1)/2
    mov     r8d, eax

    mov     ecx, 1
.loop:
    cmp     ecx, edi
    jg      .none
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, r8d
    je      .found
    jg      .none
    inc     ecx
    jmp     .loop

.found:
    mov     eax, ecx
    ret

.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
