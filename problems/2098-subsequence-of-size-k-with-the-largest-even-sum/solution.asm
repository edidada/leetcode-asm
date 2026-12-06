; LeetCode 2098. Subsequence of Size K With the Largest Even Sum
; long long largestEvenSum(int *nums, int numsSize, int k)
; 升序排序后取最大的 k 个；若和为奇数，尝试一次换入换出修正奇偶性：
;   去掉 k 个中最小的奇数，换入剩余中最大的偶数；
;   去掉 k 个中最小的偶数，换入剩余中最大的奇数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global largestEvenSum
largestEvenSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k

    mov     rdi, r12
    mov     esi, r13d
    call    heap_sort

    ; 最大的 k 个元素之和（64 位）
    xor     rbx, rbx
    mov     ecx, r13d
    sub     ecx, r14d               ; n - k
.sum_loop:
    cmp     ecx, r13d
    jge     .sum_done
    movsxd  rax, dword [r12 + rcx*4]
    add     rbx, rax
    inc     ecx
    jmp     .sum_loop
.sum_done:
    test    bl, 1
    jz      .answer                 ; 已经是偶数

    mov     r8d, 0x7fffffff         ; 最大 k 个中最小的奇数
    mov     r9d, 0x7fffffff         ; 最大 k 个中最小的偶数
    mov     r10d, -1                ; 剩余中最大的偶数
    mov     r11d, -1                ; 剩余中最大的奇数

    ; 前 k 大：下标 n-k .. n-1
    mov     ecx, r13d
    sub     ecx, r14d
.top_loop:
    cmp     ecx, r13d
    jge     .top_done
    mov     eax, dword [r12 + rcx*4]
    test    al, 1
    jz      .top_even
    cmp     eax, r8d
    cmovl   r8d, eax
    jmp     .top_next
.top_even:
    cmp     eax, r9d
    cmovl   r9d, eax
.top_next:
    inc     ecx
    jmp     .top_loop
.top_done:

    ; 剩余部分：下标 0 .. n-k-1，升序扫描，后出现的更大
    xor     ecx, ecx
    mov     edx, r13d
    sub     edx, r14d
.out_loop:
    cmp     ecx, edx
    jge     .out_done
    mov     eax, dword [r12 + rcx*4]
    test    al, 1
    jz      .out_even
    mov     r11d, eax
    jmp     .out_next
.out_even:
    mov     r10d, eax
.out_next:
    inc     ecx
    jmp     .out_loop
.out_done:

    mov     rax, -1
    ; 方案一：去掉最小奇数，加入最大偶数
    cmp     r8d, 0x7fffffff
    je      .cand2
    cmp     r10d, -1
    je      .cand2
    movsxd  rcx, r8d
    movsxd  rdx, r10d
    mov     rsi, rbx
    sub     rsi, rcx
    add     rsi, rdx
    cmp     rsi, rax
    cmovg   rax, rsi
.cand2:
    ; 方案二：去掉最小偶数，加入最大奇数
    cmp     r9d, 0x7fffffff
    je      .answer
    cmp     r11d, -1
    je      .answer
    movsxd  rcx, r9d
    movsxd  rdx, r11d
    mov     rsi, rbx
    sub     rsi, rcx
    add     rsi, rdx
    cmp     rsi, rax
    cmovg   rax, rsi
.answer:
    test    bl, 1
    jnz     .ret
    mov     rax, rbx
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; ---------------------------------------------------------------
; void heap_sort(int *a, int n)  — 升序堆排序，内部辅助函数
; rdi = a, esi = n
; ---------------------------------------------------------------
heap_sort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     r12, rdi
    mov     r13d, esi

    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx                     ; start = n/2 - 1
.build:
    test    ebx, ebx
    js      .build_done
    mov     rdi, r12
    mov     esi, ebx
    mov     edx, r13d
    call    sift_down
    dec     ebx
    jmp     .build
.build_done:
    mov     ebx, r13d
    dec     ebx                     ; end = n - 1
.extract:
    test    ebx, ebx
    jle     .done
    mov     eax, dword [r12]
    mov     ecx, dword [r12 + rbx*4]
    mov     dword [r12], ecx
    mov     dword [r12 + rbx*4], eax
    mov     rdi, r12
    xor     esi, esi
    mov     edx, ebx
    call    sift_down
    dec     ebx
    jmp     .extract
.done:
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; void sift_down(int *a, int root, int end)  — end 为开区间
; rdi = a, esi = root, edx = end
sift_down:
    mov     ecx, esi
.loop:
    lea     r8d, [rcx + rcx + 1]    ; child = 2*root + 1
    cmp     r8d, edx
    jge     .done
    lea     r9d, [r8 + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     eax, dword [rdi + r8*4]
    mov     r10d, dword [rdi + r9*4]
    cmp     eax, r10d
    jge     .no_right
    mov     r8d, r9d
.no_right:
    mov     eax, dword [rdi + rcx*4]
    mov     r10d, dword [rdi + r8*4]
    cmp     eax, r10d
    jge     .done
    mov     dword [rdi + rcx*4], r10d
    mov     dword [rdi + r8*4], eax
    mov     ecx, r8d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
