; LeetCode 3824. Minimum K to Reduce Array Within Limit
; int minimumK(int *nums, int numsSize)
; nonPositive(nums, k) = sum(ceil(nums[i]/k))，随 k 单调下降，而 k^2 单调上升，
; 因此对 k 做二分：找到最小的 k 使 sum(ceil(nums[i]/k)) <= k*k。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minimumK
minimumK:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    xor     r14d, r14d              ; 最大元素
    xor     ecx, ecx
.mx:
    cmp     ecx, r13d
    jge     .hi
    mov     eax, dword [r12 + rcx*4]
    cmp     eax, r14d
    jle     .mx_next
    mov     r14d, eax
.mx_next:
    inc     ecx
    jmp     .mx
.hi:
    mov     r15d, r14d              ; hi = max(maxv, n)
    cmp     r15d, r13d
    jge     .search
    mov     r15d, r13d
.search:
    mov     ebx, 1                  ; lo
.loop:
    cmp     ebx, r15d
    jge     .done
    mov     eax, ebx
    add     eax, r15d
    shr     eax, 1                  ; mid
    mov     r8d, eax                ; 保存 mid
    movsxd  r9, eax
    ; sum ceil(nums[i]/mid)
    xor     r10, r10
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .cmp
    movsxd  rax, dword [r12 + rcx*4]
    xor     edx, edx
    add     rax, r9
    dec     rax
    div     r9                      ; (a + mid - 1) / mid
    add     r10, rax
    inc     ecx
    jmp     .sum
.cmp:
    mov     rax, r9
    imul    rax, r9                 ; mid^2
    cmp     r10, rax
    jg      .raise
    mov     r15d, r8d               ; hi = mid
    jmp     .loop
.raise:
    lea     ebx, [r8 + 1]           ; lo = mid + 1
    jmp     .loop
.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits