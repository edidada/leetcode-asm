; LeetCode 1317. Convert Integer to the Sum of Two No-Zero Integers
; int *getNoZeroIntegers(int n, int *returnSize)
; 从小到大枚举 A，检查 A 与 B = n - A 的十进制表示中都不含 0。
; 找到后写入静态的两元素缓冲区。
;
; System V AMD64 ABI: edi = n, rsi = returnSize

default rel

section .bss
align 4
nozero_result:
    resd 2

section .text
global getNoZeroIntegers
getNoZeroIntegers:
    mov     r10, rsi                ; returnSize
    lea     r8, [rel nozero_result]
    mov     ecx, 1                  ; A

.try:
    mov     eax, ecx
    mov     r9d, 10
.check_a:
    test    eax, eax
    jz      .a_ok
    xor     edx, edx
    div     r9d
    test    edx, edx
    jz      .next
    jmp     .check_a

.a_ok:
    mov     eax, edi
    sub     eax, ecx                ; B
    mov     r11d, eax
.check_b:
    test    eax, eax
    jz      .found
    xor     edx, edx
    div     r9d
    test    edx, edx
    jz      .next
    jmp     .check_b

.found:
    mov     dword [r8], ecx
    mov     dword [r8 + 4], r11d
    mov     dword [r10], 2
    mov     rax, r8
    ret

.next:
    inc     ecx
    cmp     ecx, edi
    jl      .try

    ; 题目保证有解，这里只是兜底
    mov     dword [r8], 1
    lea     eax, [rdi - 1]
    mov     dword [r8 + 4], eax
    mov     dword [r10], 2
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
