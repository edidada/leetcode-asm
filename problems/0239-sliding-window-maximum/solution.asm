; LeetCode 239. Sliding Window Maximum
; int *slidingWindowMaximum(int *nums, int n, int k, int *returnSize)
; 单调队列。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = k, rcx = returnSize

default rel

section .bss
align 8
sw_deque:
    resd 100002
sw_res:
    resd 100001

section .text
global slidingWindowMaximum
slidingWindowMaximum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r12, rcx
    lea     r8, [rel sw_deque]
    lea     r11, [rel sw_res]
    xor     r9d, r9d
    xor     r10d, r10d
    xor     ebx, ebx
    xor     ebp, ebp
.loop:
    cmp     ebx, esi
    jge     .done
    mov     eax, dword [rdi + rbx * 4]
.pop_back:
    cmp     r10d, r9d
    jle     .pop_front
    mov     ecx, dword [r8 + r10 * 4 - 4]
    cmp     dword [rdi + rcx * 4], eax
    jge     .pop_front
    dec     r10d
    jmp     .pop_back
.pop_front:
    mov     ecx, ebx
    sub     ecx, edx
    cmp     r9d, r10d
    jge     .push
    mov     r13d, dword [r8 + r9 * 4]
    cmp     r13d, ecx
    jg      .push
    inc     r9d
    jmp     .pop_front
.push:
    mov     dword [r8 + r10 * 4], ebx
    inc     r10d
    mov     ecx, ebx
    inc     ecx
    cmp     ecx, edx
    jl      .next
    mov     ecx, dword [r8 + r9 * 4]
    mov     ecx, dword [rdi + rcx * 4]
    mov     dword [r11 + rbp * 4], ecx
    inc     ebp
.next:
    inc     ebx
    jmp     .loop
.done:
    mov     dword [r12], ebp
    lea     rax, [rel sw_res]
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
