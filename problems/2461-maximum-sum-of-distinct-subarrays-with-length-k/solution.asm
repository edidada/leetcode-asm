; LeetCode 2461. Maximum Sum of Distinct Subarrays With Length K
; long long maximumSubarraySum(int *nums, int numsSize, int k)
; 滑动窗口：维护窗口和与窗口内不同元素个数。窗口长度恰好为 k 且
; 不同元素个数也为 k 时更新答案。窗口收缩时同步清空计数，保证可重复调用。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

default rel

section .bss
align 4
mss_counts:
    resd 100002

section .text
global maximumSubarraySum
maximumSubarraySum:
    push    rbx
    mov     ebx, edx                ; k
    lea     r10, [rel mss_counts]
    xor     eax, eax                ; tail / i
    xor     ecx, ecx                ; head
    xor     r8d, r8d                ; window sum
    xor     r9d, r9d                ; distinct count
    mov     r11, -1                 ; best sum

.loop:
    cmp     eax, esi
    jge     .cleanup
    mov     edx, dword [rdi + rax*4]
    add     r8, rdx
    cmp     dword [r10 + rdx*4], 0
    jne     .seen
    inc     r9d
.seen:
    inc     dword [r10 + rdx*4]
    inc     eax

.shrink:
    mov     edx, eax
    sub     edx, ecx                ; window size
    cmp     edx, ebx
    jle     .check
    mov     edx, dword [rdi + rcx*4]
    sub     r8, rdx
    dec     dword [r10 + rdx*4]
    jnz     .shrunk
    dec     r9d
.shrunk:
    inc     ecx
    jmp     .shrink

.check:
    cmp     edx, ebx
    jne     .loop
    cmp     r9d, ebx
    jne     .loop
    cmp     r8, r11
    jle     .loop
    mov     r11, r8
    jmp     .loop

.cleanup:
    cmp     ecx, eax
    jge     .finish
    mov     edx, dword [rdi + rcx*4]
    dec     dword [r10 + rdx*4]
    inc     ecx
    jmp     .cleanup

.finish:
    mov     rax, r11
    cmp     r11, -1
    jne     .ret
    xor     eax, eax
.ret:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
