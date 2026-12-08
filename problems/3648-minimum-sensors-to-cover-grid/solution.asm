; LeetCode 3648. Minimum Sensors to Cover Grid
; int minSensors(int n, int m, int k)
; 一个传感器覆盖切比雪夫距离 <= k 的方格，即 (2k+1) x (2k+1) 的正方形。
; 行、列分别用长度为 2k+1 的区间覆盖，答案为
;   ceil(n / (2k+1)) * ceil(m / (2k+1))
;
; System V AMD64 ABI: edi = n, esi = m, edx = k

default rel

section .text
global minSensors
minSensors:
    mov     r8d, esi                ; m
    lea     ecx, [rdx + rdx + 1]     ; cover = 2k + 1

    mov     eax, edi
    add     eax, ecx
    dec     eax
    xor     edx, edx
    div     ecx
    mov     r9d, eax                ; ceil(n / cover)

    mov     eax, r8d
    add     eax, ecx
    dec     eax
    xor     edx, edx
    div     ecx

    imul    eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
