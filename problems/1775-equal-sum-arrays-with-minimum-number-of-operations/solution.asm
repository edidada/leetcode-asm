; LeetCode 1775. Equal Sum Arrays With Minimum Number of Operations
; int minOperationsEqualSum(int *nums1, int nums1Size,
;                           int *nums2, int nums2Size)
; 先让 sum1 >= sum2，需要缩小差值 delta。把 sum 较大数组的每个元素能减少的量
; (x-1)，以及较小数组每个元素能增加的量 (6-x) 都统计到 1..5 的桶里，
; 从最大增益 5 开始贪心使用。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size,
;                     rdx = nums2, ecx = nums2Size

default rel

section .bss
align 4
eq_sum_gain:
    resd 6

section .text
global minOperationsEqualSum
minOperationsEqualSum:
    ; 计算两个数组的和
    xor     r8d, r8d
    xor     r10d, r10d
.sum1:
    cmp     r10d, esi
    jge     .sum1_done
    movsxd  rax, dword [rdi + r10*4]
    add     r8, rax
    inc     r10d
    jmp     .sum1
.sum1_done:
    xor     r9d, r9d
    xor     r10d, r10d
.sum2:
    cmp     r10d, ecx
    jge     .sum2_done
    movsxd  rax, dword [rdx + r10*4]
    add     r9, rax
    inc     r10d
    jmp     .sum2
.sum2_done:
    mov     r10, r8
    sub     r10, r9                 ; delta = sum1 - sum2
    jns     .have_delta
    xchg    rdi, rdx
    xchg    esi, ecx
    neg     r10

.have_delta:
    test    r10, r10
    jz      .zero

    lea     r11, [rel eq_sum_gain]
    xor     eax, eax
    mov     dword [r11], eax
    mov     dword [r11 + 4], eax
    mov     dword [r11 + 8], eax
    mov     dword [r11 + 12], eax
    mov     dword [r11 + 16], eax
    mov     dword [r11 + 20], eax

    ; 较大和数组：每个元素最多减少 x-1
    xor     r8d, r8d
.count1:
    cmp     r8d, esi
    jge     .count2_init
    mov     eax, dword [rdi + r8*4]
    dec     eax
    inc     dword [r11 + rax*4]
    inc     r8d
    jmp     .count1

.count2_init:
    xor     r9d, r9d
.count2:
    cmp     r9d, ecx
    jge     .greedy_init
    mov     eax, 6
    sub     eax, dword [rdx + r9*4]
    inc     dword [r11 + rax*4]
    inc     r9d
    jmp     .count2

.greedy_init:
    xor     r8d, r8d                ; 操作次数
    mov     ecx, 5
.greedy:
    test    ecx, ecx
    jle     .finish
    test    r10, r10
    jle     .finish
    mov     r9d, dword [r11 + rcx*4]
    test    r9d, r9d
    jz      .greedy_next

    mov     rax, r10
    add     rax, rcx
    dec     rax
    xor     edx, edx
    div     rcx                     ; ceil(delta / g)
    cmp     eax, r9d
    jle     .use
    mov     eax, r9d
.use:
    mov     r9d, eax                ; 使用次数
    imul    eax, ecx
    sub     r10, rax
    add     r8d, r9d

.greedy_next:
    dec     ecx
    jmp     .greedy

.finish:
    test    r10, r10
    jg      .impossible
    mov     eax, r8d
    ret
.impossible:
    mov     eax, -1
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
