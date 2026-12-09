; LeetCode 3719. Longest Balanced Subarray I
; int longestBalanced(int *nums, int numsSize)
; 枚举左端点，用「时间戳」标记某个数值是否在当前窗口出现过，
; 统计不同偶数/不同奇数的个数，相等即平衡。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
seen_mark:  resd 100002
stamp:      resd 1

section .text
global longestBalanced
longestBalanced:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    lea     r11, [rel seen_mark]
    xor     r10d, r10d              ; best
    xor     ebx, ebx                ; l

.loop_l:
    cmp     ebx, r13d
    jge     .done
    mov     eax, dword [rel stamp]
    inc     eax
    mov     dword [rel stamp], eax
    mov     r9d, eax                ; 当前标记

    xor     r8d, r8d                ; 不同偶数
    xor     r15d, r15d              ; 不同奇数
    mov     r14d, ebx               ; r
.rloop:
    cmp     r14d, r13d
    jge     .next_l
    movsxd  rax, dword [r12 + r14*4]
    cmp     dword [r11 + rax*4], r9d
    je      .seen
    mov     dword [r11 + rax*4], r9d
    test    eax, 1
    jnz     .odd
    inc     r8d
    jmp     .seen
.odd:
    inc     r15d
.seen:
    cmp     r8d, r15d
    jne     .r_next
    mov     eax, r14d
    sub     eax, ebx
    inc     eax
    cmp     eax, r10d
    jle     .r_next
    mov     r10d, eax
.r_next:
    inc     r14d
    jmp     .rloop

.next_l:
    inc     ebx
    jmp     .loop_l

.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
