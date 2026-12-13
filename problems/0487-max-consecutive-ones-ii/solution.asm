; LeetCode 487. Max Consecutive Ones II
; int findMaxConsecutiveOnesII(int *nums, int numsSize)
; 滑动窗口：窗口内最多允许一个 0。

default rel

section .text

global findMaxConsecutiveOnesII
findMaxConsecutiveOnesII:
    xor     eax, eax                 ; best
    xor     ecx, ecx                 ; left
    xor     edx, edx                 ; zeros in window
    xor     r8d, r8d                 ; right
.loop:
    cmp     r8d, esi
    jge     .done
    movsxd  r9, r8d
    cmp     dword [rdi + r9*4], 0
    jne     .shrink
    inc     edx
.shrink:
    cmp     edx, 1
    jle     .rec
    movsxd  r9, ecx
    cmp     dword [rdi + r9*4], 0
    jne     .sl
    dec     edx
.sl:
    inc     ecx
    jmp     .shrink
.rec:
    mov     r9d, r8d
    sub     r9d, ecx
    inc     r9d
    cmp     r9d, eax
    jle     .next
    mov     eax, r9d
.next:
    inc     r8d
    jmp     .loop
.done:
    ret