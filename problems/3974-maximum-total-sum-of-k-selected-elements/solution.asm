; LeetCode 3974. Maximum Total Sum of K Selected Elements
; long long maxSum(int *nums, int numsSize, int k, int mul)
; 先用 qsort 升序排序，再倒着取 k 个最大的：第 i 个处理的元素乘 max(1, mul - i)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = mul

default rel

extern qsort

section .text
global maxSum
maxSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15d, ecx               ; mul

    ; qsort(nums, n, 4, cmp_int_asc)
    mov     rdi, r12
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp_int_asc]
    call    qsort wrt ..plt

    xor     rbx, rbx                ; 总和
    xor     ebp, ebp                ; i
.loop:
    cmp     ebp, r14d
    jge     .done
    ; 取第 i 大的元素：nums[n-1-i]
    mov     eax, r13d
    dec     eax
    sub     eax, ebp
    cdqe
    mov     r8d, [r12 + rax*4]
    ; 系数 = max(1, mul - i)
    mov     r9d, r15d
    sub     r9d, ebp
    cmp     r9d, 1
    jge     .mult
    mov     r9d, 1
.mult:
    movsxd  rax, r8d
    movsxd  rdx, r9d
    imul    rax, rdx
    add     rbx, rax
    inc     ebp
    jmp     .loop
.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int cmp_int_asc(const int *a, const int *b)
cmp_int_asc:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jl      .less
    jg      .greater
    xor     eax, eax
    ret
.less:
    mov     eax, -1
    ret
.greater:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits