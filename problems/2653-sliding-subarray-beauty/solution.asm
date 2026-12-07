; LeetCode 2653. Sliding Subarray Beauty
; int *getSubarrayBeauty(int *nums, int numsSize, int k, int x, int *returnSize)
; 值域 [-50, 50]，用计数数组维护滑动窗口，每次线性扫描找第 x 小。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k,
;                     ecx = x, r8 = returnSize

default rel

section .bss
align 4
sb_res: resd 100001
sb_cnt: resd 101

section .text
global getSubarrayBeauty
getSubarrayBeauty:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15d, ecx               ; x
    mov     r10, r8                 ; returnSize（本函数无外部调用）

    lea     rbx, [rel sb_cnt]
    lea     rbp, [rel sb_res]

    mov     eax, r13d
    sub     eax, r14d
    inc     eax
    mov     dword [r10], eax        ; n - k + 1

    ; 清空计数
    xor     eax, eax
.clear:
    cmp     eax, 101
    jge     .first
    mov     dword [rbx + rax*4], 0
    inc     eax
    jmp     .clear

    ; 第一个窗口
.first:
    xor     ecx, ecx
.first_loop:
    cmp     ecx, r14d
    jge     .main_setup
    mov     eax, dword [r12 + rcx*4]
    add     eax, 50
    inc     dword [rbx + rax*4]
    inc     ecx
    jmp     .first_loop

.main_setup:
    xor     r8d, r8d                ; 窗口起点 s
.main:
    mov     eax, r13d
    sub     eax, r14d
    cmp     r8d, eax
    jg      .done

    ; 找第 x 小
    xor     ecx, ecx                ; 值（0..100）
    xor     edx, edx                ; 累计个数
.find:
    mov     eax, dword [rbx + rcx*4]
    add     edx, eax
    cmp     edx, r15d
    jge     .found
    inc     ecx
    jmp     .find

.found:
    mov     eax, ecx
    sub     eax, 50
    test    eax, eax
    js      .store
    xor     eax, eax                ; 非负贡献 0
.store:
    mov     dword [rbp + r8*4], eax

    ; 滑动窗口
    mov     ecx, r8d
    add     ecx, r14d
    cmp     ecx, r13d
    jge     .next
    mov     eax, dword [r12 + r8*4]
    add     eax, 50
    dec     dword [rbx + rax*4]
    mov     eax, dword [r12 + rcx*4]
    add     eax, 50
    inc     dword [rbx + rax*4]

.next:
    inc     r8d
    jmp     .main

.done:
    mov     rax, rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
