; LeetCode 3255. Find the Power of K-Size Subarrays II
; int *resultsArray(int *nums, int numsSize, int k, int *returnSize)
; 预处理 run[i]：以 i 结尾的连续 +1 段长度。
; 窗口 [s, s+k-1] 有定义当且仅当 run[s+k-1] >= k，
; 此时答案为 nums[s+k-1]，否则为 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

default rel

section .bss
align 4
r5_run:
    resd 100005
r5_res:
    resd 100005

section .text
global resultsArray
resultsArray:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15, rcx                ; returnSize

    lea     rdi, [rel r5_run]
    mov     dword [rdi], 1
    mov     ecx, 1
.build:
    cmp     ecx, r13d
    jge     .built
    mov     eax, dword [r12 + rcx*4]
    mov     edx, dword [r12 + rcx*4 - 4]
    inc     edx
    cmp     eax, edx
    jne     .new_run
    mov     eax, dword [rdi + rcx*4 - 4]
    inc     eax
    jmp     .store_run
.new_run:
    mov     eax, 1
.store_run:
    mov     dword [rdi + rcx*4], eax
    inc     ecx
    jmp     .build
.built:

    mov     eax, r13d
    sub     eax, r14d
    inc     eax
    mov     dword [r15], eax
    test    eax, eax
    jle     .done
    mov     r10d, eax

    xor     ebx, ebx
.window:
    cmp     ebx, r10d
    jge     .done
    mov     ecx, ebx
    add     ecx, r14d
    dec     ecx                     ; s + k - 1
    mov     edx, dword [rdi + rcx*4]
    cmp     edx, r14d
    jl      .bad
    mov     eax, dword [r12 + rcx*4]
    jmp     .store
.bad:
    mov     eax, -1
.store:
    lea     rsi, [rel r5_res]
    mov     dword [rsi + rbx*4], eax
    inc     ebx
    jmp     .window

.done:
    lea     rax, [rel r5_res]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
