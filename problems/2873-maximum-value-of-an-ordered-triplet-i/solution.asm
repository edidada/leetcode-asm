; LeetCode 2873. Maximum Value of an Ordered Triplet I
; long long maximumTripletValue(int *nums, int numsSize)
; 暴力枚举 i < j < k，用 64 位计算 (nums[i] - nums[j]) * nums[k]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global maximumTripletValue
maximumTripletValue:
    xor     eax, eax                ; 最大值
    xor     ecx, ecx                ; i
.outer:
    lea     edx, [rsi - 2]
    cmp     ecx, edx
    jge     .done
    mov     r8d, ecx
    inc     r8d                     ; j
.middle:
    lea     edx, [rsi - 1]
    cmp     r8d, edx
    jge     .next_i
    mov     r9d, r8d
    inc     r9d                     ; k
.inner:
    cmp     r9d, esi
    jge     .next_j
    movsxd  r10, dword [rdi + rcx*4]
    movsxd  r11, dword [rdi + r8*4]
    sub     r10, r11
    movsxd  r11, dword [rdi + r9*4]
    imul    r10, r11
    cmp     r10, rax
    jle     .next_k
    mov     rax, r10
.next_k:
    inc     r9d
    jmp     .inner
.next_j:
    inc     r8d
    jmp     .middle
.next_i:
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
