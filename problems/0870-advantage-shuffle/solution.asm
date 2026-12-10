; LeetCode 870. Advantage Shuffle
; int* advantageCount(int* nums1, int nums1Size, int* nums2, int nums2Size, int* returnSize)
;
; 把 nums2 的下标按值排序，把 nums1 升序排序，双指针贪心分配：
; 对 nums2 中最大的未处理元素，若 nums1 当前最大值能赢就用最大值，否则用最小值（必输）。

extern qsort

%define MAXN 100000

section .data
align 8
g_nums2: dq 0

section .bss
align 4
idx: resd MAXN
out: resd MAXN

section .text
; int cmp_int(const void* a, const void* b)
cmp_int:
    mov     eax, [rdi]
    mov     edx, [rsi]
    sub     eax, edx
    ret

; int cmp_idx(const void* a, const void* b) —— 按下标对应的 nums2 值比较
cmp_idx:
    mov     eax, [rdi]
    mov     edx, [rsi]
    mov     rcx, [rel g_nums2]
    movsxd  rax, eax
    movsxd  rdx, edx
    mov     eax, [rcx + rax*4]
    mov     edx, [rcx + rdx*4]
    sub     eax, edx
    ret

global advantageCount
advantageCount:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi           ; nums1
    mov     r12d, esi          ; n1
    mov     r13, rdx           ; nums2
    mov     r14d, ecx          ; n2
    mov     r15, r8            ; returnSize
    mov     [rel g_nums2], rdx

    ; qsort(nums1, n1, 4, cmp_int)
    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp_int]
    call    qsort wrt ..plt

    ; idx[i] = i
    lea     rdi, [rel idx]
    xor     eax, eax
.il:
    cmp     eax, r14d
    jge     .ild
    mov     [rdi + rax*4], eax
    inc     eax
    jmp     .il
.ild:
    mov     rdi, rdi
    movsxd  rsi, r14d
    mov     edx, 4
    lea     rcx, [rel cmp_idx]
    call    qsort wrt ..plt

    xor     ebp, ebp           ; lo
    mov     r10d, r12d
    dec     r10d               ; hi
    mov     r11d, r14d
    dec     r11d               ; k（从大到小）
.k:
    test    r11d, r11d
    js      .kd
    lea     r9, [rel idx]
    movsxd  rax, r11d
    mov     eax, [r9 + rax*4]  ; 原始下标
    movsxd  rcx, eax
    mov     edx, [r13 + rcx*4] ; nums2[j]
    ; 若 nums1[hi] > nums2[j] 用 hi
    movsxd  rcx, r10d
    mov     r8d, [rbx + rcx*4]
    cmp     r8d, edx
    jle     .use_lo
    lea     rdi, [rel out]
    mov     [rdi + rax*4], r8d
    dec     r10d
    jmp     .knext
.use_lo:
    movsxd  rcx, ebp
    mov     r8d, [rbx + rcx*4]
    lea     rdi, [rel out]
    mov     [rdi + rax*4], r8d
    inc     ebp
.knext:
    dec     r11d
    jmp     .k
.kd:
    mov     [r15], r14d
    lea     rax, [rel out]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits