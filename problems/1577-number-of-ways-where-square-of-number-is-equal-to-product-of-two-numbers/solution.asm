; LeetCode 1577. Number of Ways Where Square of Number Is Equal to Product of Two Numbers
; int numTriplets(int *nums1, int nums1Size, int *nums2, int nums2Size)
; 分别统计 nums1[i]^2 == nums2[j]*nums2[k] 与反向的答案。
; 先把两个数组计数排序，再对每个平方目标用双指针统计乘积相等的无序对。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size,
;                     rdx = nums2, ecx = nums2Size

default rel

section .bss
pairs_sorted1:
    resd 100000
pairs_sorted2:
    resd 100000
pairs_count:
    resd 100001

section .text
global numTriplets
numTriplets:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8                  ; 保持调用前 16 字节栈对齐
    mov     rbx, rdi                ; nums1
    mov     r12d, esi               ; n1
    mov     r13, rdx                ; nums2
    mov     r14d, ecx               ; n2

    mov     rdi, rbx
    mov     esi, r12d
    lea     rdx, [rel pairs_sorted1]
    call    sort_asc

    mov     rdi, r13
    mov     esi, r14d
    lea     rdx, [rel pairs_sorted2]
    call    sort_asc

    xor     r15, r15                ; 总答案
    xor     ebp, ebp
.loop1:
    cmp     ebp, r12d
    jge     .loop2_init
    mov     eax, dword [rbx + rbp*4]
    imul    rax, rax                ; target = nums1[i]^2
    mov     rdx, rax
    lea     rdi, [rel pairs_sorted2]
    mov     esi, r14d
    call    count_pairs
    add     r15, rax
    inc     ebp
    jmp     .loop1

.loop2_init:
    xor     ebp, ebp
.loop2:
    cmp     ebp, r14d
    jge     .finish
    mov     eax, dword [r13 + rbp*4]
    imul    rax, rax
    mov     rdx, rax
    lea     rdi, [rel pairs_sorted1]
    mov     esi, r12d
    call    count_pairs
    add     r15, rax
    inc     ebp
    jmp     .loop2

.finish:
    mov     eax, r15d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

; void sort_asc(int *src, int n, int *dst)
; rdi = src, esi = n, rdx = dst；使用计数排序（值域 0..100000）
sort_asc:
    lea     r8, [rel pairs_count]
    xor     ecx, ecx
.zero:
    cmp     ecx, 100001
    jge     .count_init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero
.count_init:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .build
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count
.build:
    xor     ecx, ecx                ; 当前值
    xor     r9d, r9d                ; 输出下标
.build_loop:
    cmp     ecx, 100001
    jge     .done
    mov     r10d, dword [r8 + rcx*4]
    test    r10d, r10d
    jz      .next_value
.repeat:
    mov     dword [rdx + r9*4], ecx
    inc     r9d
    dec     r10d
    jnz     .repeat
.next_value:
    inc     ecx
    jmp     .build_loop
.done:
    ret

; long count_pairs(int *a, int n, long long target)
; rdi = a, esi = n, rdx = target；返回乘积等于 target 的无序对个数
count_pairs:
    xor     eax, eax                ; 答案
    xor     r8d, r8d                ; 左指针
    mov     r9d, esi
    dec     r9d                     ; 右指针
.loop:
    cmp     r8d, r9d
    jge     .done
    mov     r10d, dword [rdi + r8*4]
    mov     r11d, dword [rdi + r9*4]
    mov     rcx, r10
    imul    rcx, r11
    cmp     rcx, rdx
    jl      .less
    jg      .greater

    cmp     r10d, r11d
    je      .same
    xor     ecx, ecx                ; 左侧相同值个数
.dup_low:
    cmp     dword [rdi + r8*4], r10d
    jne     .dup_low_done
    inc     ecx
    inc     r8d
    jmp     .dup_low
.dup_low_done:
    xor     esi, esi                ; 右侧相同值个数
.dup_high:
    cmp     dword [rdi + r9*4], r11d
    jne     .dup_high_done
    inc     esi
    dec     r9d
    jmp     .dup_high
.dup_high_done:
    imul    ecx, esi
    add     eax, ecx
    jmp     .loop

.same:
    mov     ecx, r9d
    sub     ecx, r8d
    inc     ecx                     ; 相同元素个数
    mov     esi, ecx
    dec     esi
    imul    ecx, esi
    shr     ecx, 1                  ; C(cnt, 2)
    add     eax, ecx
    jmp     .done

.less:
    inc     r8d
    jmp     .loop
.greater:
    dec     r9d
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
