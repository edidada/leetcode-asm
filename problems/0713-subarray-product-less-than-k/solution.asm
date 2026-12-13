; LeetCode 713. Subarray Product Less Than K
; int numSubarrayProductLessThanK(int *nums, int numsSize, int k)
;
; 滑动窗口维护乘积，收缩到小于 k 后累加以当前右端结尾的合法子数组个数。

default rel

section .text

global numSubarrayProductLessThanK
numSubarrayProductLessThanK:
    push    rbx
    movsxd  r11, edx
    xor     ebx, ebx
    cmp     r11, 1
    jle     .zero
    mov     r8, 1
    xor     ecx, ecx
    xor     r9d, r9d
.loop:
    cmp     r9d, esi
    jge     .done
    movsxd  r10, dword [rdi + r9*4]
    imul    r8, r10
.shrink:
    cmp     r8, r11
    jl      .add
    movsxd  r10, dword [rdi + rcx*4]
    mov     rax, r8
    xor     edx, edx
    div     r10
    mov     r8, rax
    inc     ecx
    jmp     .shrink
.add:
    mov     r10d, r9d
    sub     r10d, ecx
    inc     r10d
    add     ebx, r10d
    inc     r9d
    jmp     .loop
.done:
    mov     eax, ebx
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     rbx
    ret
