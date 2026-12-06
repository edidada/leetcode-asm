; LeetCode 1918. Kth Smallest Subarray Sum
; int kthSmallestSubarraySum(int *nums, int numsSize, int k)
; 二分答案：对候选和 mid，用滑动窗口统计和不超过 mid 的子数组个数。
; 若个数 >= k，说明第 k 小的和不超过 mid，收缩上界；否则增大下界。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global kthSmallestSubarraySum
kthSmallestSubarraySum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n
    movsxd  r13, edx                ; k

    ; lo = 最小元素, hi = 所有元素之和
    movsxd  r14, dword [rbx]
    xor     r15d, r15d
    xor     ecx, ecx
.sum_loop:
    cmp     ecx, r12d
    jge     .search
    movsxd  rax, dword [rbx + rcx*4]
    add     r15, rax
    cmp     rax, r14
    jge     .sum_next
    mov     r14, rax
.sum_next:
    inc     ecx
    jmp     .sum_loop

.search:
    cmp     r14, r15
    jge     .found
    mov     rax, r15
    sub     rax, r14
    shr     rax, 1
    add     rax, r14
    mov     r8, rax                 ; mid

    ; 统计和 <= mid 的子数组个数
    xor     r9, r9                  ; count
    xor     r10, r10                ; window sum
    xor     ecx, ecx                ; left
    xor     edx, edx                ; right
.count_loop:
    cmp     edx, r12d
    jge     .count_done
    movsxd  rax, dword [rbx + rdx*4]
    add     r10, rax
.window:
    cmp     r10, r8
    jle     .window_ok
    movsxd  rax, dword [rbx + rcx*4]
    sub     r10, rax
    inc     ecx
    jmp     .window
.window_ok:
    mov     rax, rdx
    sub     rax, rcx
    inc     rax                     ; right - left + 1
    add     r9, rax
    inc     edx
    jmp     .count_loop

.count_done:
    cmp     r9, r13
    jge     .shrink
    lea     r14, [r8 + 1]           ; lo = mid + 1
    jmp     .search
.shrink:
    mov     r15, r8                 ; hi = mid
    jmp     .search

.found:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
