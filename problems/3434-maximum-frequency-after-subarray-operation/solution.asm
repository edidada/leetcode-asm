; LeetCode 3434. Maximum Frequency After Subarray Operation
; int maxFrequency(int *nums, int numsSize, int k)
; We only need to maximize the frequency of the value k.  Choose a source
; value v and add (k - v) to a subarray.  For each v, Kadane's algorithm
; maximizes count(v) - count(k) over subarrays; add the base count(k).
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, return value eax

default rel

section .text
global maxFrequency
maxFrequency:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k

    xor     r15d, r15d              ; base = count of k
    xor     ecx, ecx
.count_base:
    cmp     ecx, r13d
    jge     .base_done
    cmp     dword [r12 + rcx*4], r14d
    jne     .base_next
    inc     r15d
.base_next:
    inc     ecx
    jmp     .count_base
.base_done:
    mov     ebx, r15d               ; answer starts with base

    mov     ebp, 1                  ; source value v = 1..50
.value_loop:
    cmp     ebp, 50
    jg      .done
    cmp     ebp, r14d
    je      .next_value

    xor     r9d, r9d                ; cur
    xor     r10d, r10d              ; best for this v
    xor     ecx, ecx                ; i
.scan:
    cmp     ecx, r13d
    jge     .scan_done
    mov     eax, dword [r12 + rcx*4]
    cmp     eax, ebp
    jne     .not_v
    inc     r9d
    jmp     .after_weight
.not_v:
    cmp     eax, r14d
    jne     .after_weight
    dec     r9d
.after_weight:
    test    r9d, r9d
    jns     .positive
    xor     r9d, r9d
.positive:
    cmp     r9d, r10d
    cmovg   r10d, r9d
    inc     ecx
    jmp     .scan
.scan_done:
    mov     eax, r15d
    add     eax, r10d
    cmp     eax, ebx
    cmovg   ebx, eax

.next_value:
    inc     ebp
    jmp     .value_loop

.done:
    mov     eax, ebx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
