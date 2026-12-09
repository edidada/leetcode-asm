; LeetCode 3790. Smallest All-Ones Multiple
; int minAllOneMultiple(int k)
; 从小到大算 1, 11, 111, ... 对 k 的余数，余数为 0 时的位数就是答案；
; 余数状态最多 k 个，k 步内无解即返回 -1。
;
; System V AMD64 ABI: edi = k

default rel

section .text
global minAllOneMultiple
minAllOneMultiple:
    mov     ecx, edi                ; k
    mov     eax, 1
    xor     edx, edx
    div     ecx                     ; 1 % k
    mov     r8d, edx                ; 当前余数
    mov     r9d, 1                  ; 位数
.loop:
    cmp     r9d, ecx
    jg      .none
    test    r8d, r8d
    jz      .found
    mov     eax, r8d
    imul    eax, eax, 10
    add     eax, 1
    xor     edx, edx
    div     ecx
    mov     r8d, edx
    inc     r9d
    jmp     .loop
.found:
    mov     eax, r9d
    ret
.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits