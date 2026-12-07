; LeetCode 2576. Find the Maximum Number of Marked Indices
; int maxNumOfMarkedIndices(int *nums, int numsSize)
; 排序后把数组分成左右两半，用双指针配对：i 从前半部分出发，j 从 n/2 出发，
; 若 2 * nums[i] <= nums[j] 则配成一对（标记 2 个下标），否则 j 后移。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxNumOfMarkedIndices
maxNumOfMarkedIndices:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     rdi, r12
    mov     esi, r13d
    call    hs32_sort

    mov     r14d, r13d
    sar     r14d, 1                 ; j 从 n/2 开始
    xor     ebx, ebx                ; i = 0
    xor     r15d, r15d              ; 已标记个数
.loop:
    cmp     r14d, r13d
    jge     .done
    movsxd  rax, dword [r12 + rbx*4]
    add     rax, rax
    movsxd  rcx, dword [r12 + r14*4]
    cmp     rcx, rax
    jl      .skip
    add     r15d, 2
    inc     ebx
    inc     r14d
    jmp     .loop
.skip:
    inc     r14d
    jmp     .loop
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; hs32_sift(int *a, int n, int i) —— 大顶堆下沉
hs32_sift:
    mov     esi, esi
    mov     edx, edx
.outer:
    mov     eax, edx
    add     eax, eax
    inc     eax
    cmp     eax, esi
    jge     .done
    mov     r8d, eax
    lea     r9d, [rax + 1]
    cmp     r9d, esi
    jge     .cmp
    mov     r10d, dword [rdi + r9*4]
    mov     r11d, dword [rdi + rax*4]
    cmp     r10d, r11d
    jle     .cmp
    mov     r8d, r9d
.cmp:
    mov     r10d, dword [rdi + rdx*4]
    mov     r11d, dword [rdi + r8*4]
    cmp     r11d, r10d
    jle     .done
    mov     dword [rdi + rdx*4], r11d
    mov     dword [rdi + r8*4], r10d
    mov     edx, r8d
    jmp     .outer
.done:
    ret

; hs32_sort(int *a, int n) —— 原地堆排序（升序）
hs32_sort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx
.build:
    cmp     ebx, 0
    jl      .built
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, ebx
    call    hs32_sift
    dec     ebx
    jmp     .build
.built:
    mov     ebp, r13d
    dec     ebp
.extract:
    cmp     ebp, 0
    jle     .done
    mov     eax, dword [r12]
    mov     ecx, dword [r12 + rbp*4]
    mov     dword [r12], ecx
    mov     dword [r12 + rbp*4], eax
    mov     rdi, r12
    mov     esi, ebp
    xor     edx, edx
    call    hs32_sift
    dec     ebp
    jmp     .extract
.done:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
