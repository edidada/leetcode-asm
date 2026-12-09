; LeetCode 3903/3904. Smallest Stable Index
; int firstStableIndex(int *nums, int numsSize, int k)
; 不稳定度 = 前缀最大值 - 后缀最小值。先从右往左预处理后缀最小值，
; 再从左往右维护前缀最大值并找到第一个不稳定度 <= k 的下标。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 8
fs_suf:     resd 100005

section .text
global firstStableIndex
firstStableIndex:
    lea     r8, [rel fs_suf]
    mov     eax, esi
    dec     eax
    mov     r9d, 0x7fffffff        ; 后缀最小值
.suf:
    test    eax, eax
    js      .scan
    movsxd  r10, eax
    mov     r11d, [rdi + r10*4]
    cmp     r11d, r9d
    jge     .keep
    mov     r9d, r11d
.keep:
    mov     [r8 + r10*4], r9d
    dec     eax
    jmp     .suf
.scan:
    xor     ecx, ecx
    mov     r9d, 0x80000000        ; 前缀最大值
.forward:
    cmp     ecx, esi
    jge     .none
    movsxd  r10, ecx
    mov     r11d, [rdi + r10*4]
    cmp     r11d, r9d
    jle     .kept
    mov     r9d, r11d
.kept:
    mov     eax, r9d
    sub     eax, [r8 + r10*4]
    cmp     eax, edx
    jle     .found
    inc     ecx
    jmp     .forward
.found:
    mov     eax, ecx
    ret
.none:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits