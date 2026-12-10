; LeetCode 795. Number of Subarrays with Bounded Maximum
; int numSubarrayBoundedMax(int* nums, int numsSize, int left, int right)
;
; 枚举左端点，向右维护最大值；一旦最大值超过 right 则后续区间都不合法。

section .text
global numSubarrayBoundedMax
numSubarrayBoundedMax:
    xor     r8d, r8d           ; 答案
    xor     r9d, r9d           ; 左端点
.ol:
    cmp     r9d, esi
    jge     .done
    movsxd  rax, r9d
    mov     r10d, [rdi + rax*4] ; 当前最大值
    mov     r11d, r9d           ; 右端点
.il:
    cmp     r11d, esi
    jge     .on
    movsxd  rax, r11d
    mov     eax, [rdi + rax*4]
    cmp     eax, r10d
    jle     .mx
    mov     r10d, eax
.mx:
    cmp     r10d, ecx           ; > right 则跳出
    jg      .on
    cmp     r10d, edx           ; >= left 才计数
    jl      .inext
    inc     r8d
.inext:
    inc     r11d
    jmp     .il
.on:
    inc     r9d
    jmp     .ol
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits