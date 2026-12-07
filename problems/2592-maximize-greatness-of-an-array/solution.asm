; LeetCode 2592. Maximize Greatness of an Array
; int maximizeGreatness(int *nums, int numsSize)
; 排序后用双指针匹配：i 指向待满足的位置，j 向后寻找严格大于 nums[i] 的元素，
; 找到就匹配一个，否则只移动 j。匹配数即为最大 greatness。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maximizeGreatness
maximizeGreatness:
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     rdi, r12
    mov     esi, r13d
    call    hs32_sort

    xor     r14d, r14d              ; i / 匹配数
    mov     edx, 1                  ; j
.loop:
    cmp     edx, r13d
    jge     .done
    mov     eax, dword [r12 + r14*4]
    mov     ecx, dword [r12 + rdx*4]
    cmp     ecx, eax
    jle     .next_j
    inc     r14d
    inc     edx
    jmp     .loop
.next_j:
    inc     edx
    jmp     .loop
.done:
    mov     eax, r14d
    pop     r14
    pop     r13
    pop     r12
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
