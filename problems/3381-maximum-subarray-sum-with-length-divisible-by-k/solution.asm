; LeetCode 3381. Maximum Subarray Sum With Length Divisible by K
; long long maxSubarraySum(int *nums, int numsSize, int k)
; 前缀和 + 按 (下标 mod k) 维护最小前缀和：
; 长度是 k 的倍数的子数组满足 j ≡ i (mod k)，
; 对每个 j 用同余下标里出现过的最小前缀和求最大差值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 8
ms1_minpref:
    resq 100005

section .text
global maxSubarraySum
maxSubarraySum:
    push    rbx
    push    rbp
    mov     ebp, edx                    ; k
    lea     r8, [rel ms1_minpref]
    xor     ecx, ecx
    mov     rbx, 0x7fffffffffffffff
.init:
    cmp     ecx, ebp
    jge     .init_done
    mov     qword [r8 + rcx * 8], rbx
    inc     ecx
    jmp     .init
.init_done:
    mov     qword [r8], 0               ; 前缀 0 的余数为 0
    xor     r9, r9                      ; prefix sum
    mov     r10, 0x8000000000000000     ; best = LLONG_MIN
    xor     ecx, ecx                    ; j = 0
    xor     r11d, r11d                  ; r = (j+1) mod k
.loop:
    cmp     ecx, esi
    jge     .end
    movsxd  rax, dword [rdi + rcx * 4]
    add     r9, rax                     ; prefix += nums[j]
    inc     r11d
    cmp     r11d, ebp
    jl      .r_ok
    xor     r11d, r11d
.r_ok:
    mov     rax, qword [r8 + r11 * 8]
    cmp     rax, rbx
    je      .update
    mov     rdx, r9
    sub     rdx, rax
    cmp     rdx, r10
    jle     .update
    mov     r10, rdx
.update:
    cmp     r9, rax
    jge     .next
    mov     qword [r8 + r11 * 8], r9
.next:
    inc     ecx
    jmp     .loop
.end:
    mov     rax, 0x8000000000000000
    cmp     r10, rax
    jne     .ret
    xor     r10d, r10d                  ; k > n 时没有合法子数组
.ret:
    mov     rax, r10
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
