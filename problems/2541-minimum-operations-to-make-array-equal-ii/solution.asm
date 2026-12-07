; LeetCode 2541. Minimum Operations to Make Array Equal II
; long long minOperations(int *nums1, int nums1Size,
;                        int *nums2, int nums2Size, int k)
; 令 diff[i] = nums1[i] - nums2[i]。一次操作让一个元素 +k、另一个 -k，
; 因此每个 diff 必须能被 k 整除，且 diff 总和必须为 0。
; 答案 = 正 diff 之和 / k。k == 0 时两个数组必须完全相同。
;
; System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2,
;                      ecx = nums2Size, r8d = k, 返回值 rax

default rel

section .text
global minOperations
minOperations:
    cmp     esi, ecx
    jne     .fail
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rdx
    mov     r14d, esi
    mov     r15d, r8d               ; k
    xor     ebx, ebx                ; 正 diff 之和
    xor     ebp, ebp                ; diff 总和
    test    r15d, r15d
    je      .zero_k

    test    r14d, r14d
    jle     .loopend
    xor     ecx, ecx
.loop:
    mov     eax, dword [r12 + rcx*4]
    sub     eax, dword [r13 + rcx*4]
    movsxd  r8, eax
    mov     rax, r8
    cqo
    idiv    r15                     ; rdx = diff % k
    test    rdx, rdx
    jne     .fail_pop
    add     rbp, r8
    test    r8, r8
    jle     .next
    add     rbx, r8
.next:
    inc     ecx
    cmp     ecx, r14d
    jl      .loop
.loopend:
    test    rbp, rbp
    jne     .fail_pop
    mov     rax, rbx
    cqo
    idiv    r15                     ; 答案 = 正 diff 之和 / k
    jmp     .ret

.zero_k:
    xor     ecx, ecx
.zloop:
    cmp     ecx, r14d
    jge     .zero_ok
    mov     eax, dword [r12 + rcx*4]
    cmp     eax, dword [r13 + rcx*4]
    jne     .fail_pop
    inc     ecx
    jmp     .zloop
.zero_ok:
    xor     eax, eax
    jmp     .ret

.fail_pop:
    mov     rax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.fail:
    mov     rax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
