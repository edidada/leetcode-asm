; LeetCode 2587. Rearrange Array to Maximize Prefix Score
; int maxScore(int *nums, int numsSize)
; 升序排序后从最大的元素开始累加前缀和。前缀和一旦不再为正，之后只会更小，
; 直接停止；统计正前缀的个数即可。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxScore
maxScore:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13d, esi
    mov     rdi, r12
    mov     esi, r13d
    call    hs32_sort

    xor     eax, eax                ; 得分（正前缀个数）
    xor     rbx, rbx                ; 前缀和
    mov     ecx, r13d
    dec     ecx
.loop:
    cmp     ecx, 0
    jl      .done
    movsxd  rdx, dword [r12 + rcx*4]
    add     rbx, rdx
    test    rbx, rbx
    jle     .done
    inc     eax
    dec     ecx
    jmp     .loop
.done:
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
