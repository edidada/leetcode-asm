; LeetCode 754. Reach a Number
; int reachNumber(int target)
; 走到第 k 步时总位移为 k(k+1)/2 且与总和同奇偶即可（多出的距离可以靠翻转某一步抵消 2 的倍数）。
;
; System V AMD64 ABI: edi = target

default rel

section .text
global reachNumber
reachNumber:
    mov     eax, edi
    cdq
    xor     eax, edx
    sub     eax, edx                ; |target|
    mov     r8d, eax                ; t
    xor     ecx, ecx                ; k
    xor     r9d, r9d                ; sum
.loop:
    cmp     r9d, r8d
    jge     .check
    inc     ecx
    add     r9d, ecx
    jmp     .loop
.check:
    mov     eax, r9d
    sub     eax, r8d
    test    eax, 1
    jz      .done
    inc     ecx
    add     r9d, ecx
    jmp     .check
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits