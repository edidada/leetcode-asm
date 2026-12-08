; LeetCode 3254. Find the Power of K-Size Subarrays I
; int *resultsArray(int *nums, int numsSize, int k, int *returnSize)
; 对每个长度为 k 的窗口，检查是否严格连续递增（后一个等于前一个加一）。
; 是则答案为窗口最大值（即最后一个元素），否则为 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

default rel

section .bss
align 4
r4_res:
    resd 1005

section .text
global resultsArray
resultsArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15, rcx                ; returnSize

    mov     eax, r13d
    sub     eax, r14d
    inc     eax                     ; out length
    mov     dword [r15], eax
    test    eax, eax
    jle     .done
    mov     r10d, eax               ; out length

    xor     ebx, ebx                ; window start
.window:
    cmp     ebx, r10d
    jge     .done
    mov     r8d, 1                  ; valid = true
    mov     ebp, 1                  ; j = 1
.check:
    cmp     ebp, r14d
    jge     .checked
    mov     ecx, ebx
    add     ecx, ebp                ; idx = s + j
    mov     edx, dword [r12 + rcx*4]
    dec     ecx
    mov     r11d, dword [r12 + rcx*4]
    inc     r11d
    cmp     edx, r11d
    je      .continue
    xor     r8d, r8d
    jmp     .checked
.continue:
    inc     ebp
    jmp     .check
.checked:
    test    r8d, r8d
    jz      .bad
    mov     ecx, ebx
    add     ecx, r14d
    dec     ecx                     ; s + k - 1
    mov     eax, dword [r12 + rcx*4]
    jmp     .store
.bad:
    mov     eax, -1
.store:
    lea     rdi, [rel r4_res]
    mov     dword [rdi + rbx*4], eax
    inc     ebx
    jmp     .window

.done:
    lea     rax, [rel r4_res]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
