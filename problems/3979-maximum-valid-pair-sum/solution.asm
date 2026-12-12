; LeetCode 3979. Maximum Valid Pair Sum
; int maxValidPairSum(int *nums, int numsSize, int k)
; 固定右端点 j，左端点必须在 [0, j-k] 内，只需维护该前缀的最大值即可。
;
; System V AMD64 ABI: rdi = nums, esi = n, edx = k

default rel

section .text
global maxValidPairSum
maxValidPairSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k

    movsxd  rbx, dword [r12]        ; 前缀最大值，先取 nums[0]
    mov     r8d, r14d               ; j = k
    mov     r9, 0x8000000000000000  ; 答案（负无穷）
.loop:
    cmp     r8d, r13d
    jge     .done
    mov     ecx, r8d
    sub     ecx, r14d
    movsxd  rdx, ecx
    movsxd  rax, dword [r12 + rdx*4]
    cmp     rax, rbx
    jle     .noup
    mov     rbx, rax
.noup:
    movsxd  rdx, r8d
    movsxd  rcx, dword [r12 + rdx*4]
    mov     rax, rbx
    add     rax, rcx
    cmp     rax, r9
    jle     .next
    mov     r9, rax
.next:
    inc     r8d
    jmp     .loop
.done:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits