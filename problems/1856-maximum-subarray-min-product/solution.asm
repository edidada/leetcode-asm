; LeetCode 1856. Maximum Subarray Min-Product
; int maxSumMinProduct(int *nums, int numsSize)
; 单调栈 + 前缀和：弹出元素时确定以该元素为最小值的最大区间，
; 区间和由前缀和相减得到，取最大乘积后对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 8
msp_prefix:
    resq 100001
align 4
msp_stack:
    resd 100000

section .text
global maxSumMinProduct
maxSumMinProduct:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    lea     rbx, [rel msp_prefix]
    lea     r12, [rel msp_stack]
    mov     r15d, esi               ; n

    mov     qword [rbx], 0          ; prefix[0] = 0
    xor     ecx, ecx
.prefix:
    cmp     ecx, r15d
    jge     .prefix_done
    movsxd  rax, dword [rdi + rcx*4]
    add     rax, qword [rbx + rcx*8]
    mov     qword [rbx + rcx*8 + 8], rax
    inc     ecx
    jmp     .prefix

.prefix_done:
    xor     r13, r13                ; best = 0
    xor     r8d, r8d                ; 栈内元素个数
    xor     r14d, r14d              ; i

.scan:
    cmp     r14d, r15d
    jg      .finish
    xor     r9d, r9d                ; 当前高度，i == n 时为哨兵 0
    cmp     r14d, r15d
    je      .have_height
    mov     r9d, dword [rdi + r14*4]

.have_height:
.pop:
    test    r8d, r8d
    jz      .push
    lea     eax, [r8 - 1]
    mov     edx, dword [r12 + rax*4] ; j = stack.top
    mov     ecx, dword [rdi + rdx*4] ; nums[j]
    cmp     ecx, r9d
    jl      .push                    ; nums[j] < 当前高度，停止弹出
    dec     r8d

    xor     ecx, ecx                 ; left = stack 非空 ? top + 1 : 0
    test    r8d, r8d
    jz      .left_ready
    lea     esi, [r8 - 1]
    mov     ecx, dword [r12 + rsi*4]
    inc     ecx
.left_ready:
    movsxd  rsi, r14d
    mov     rax, qword [rbx + rsi*8] ; prefix[i]
    movsxd  rcx, ecx
    sub     rax, qword [rbx + rcx*8] ; 区间和
    movsxd  rdx, edx
    movsxd  rcx, dword [rdi + rdx*4]
    imul    rax, rcx                 ; nums[j] * 区间和
    cmp     rax, r13
    jle     .pop
    mov     r13, rax
    jmp     .pop

.push:
    cmp     r14d, r15d
    jge     .next
    mov     dword [r12 + r8*4], r14d
    inc     r8d
.next:
    inc     r14d
    jmp     .scan

.finish:
    mov     rax, r13
    xor     edx, edx
    mov     ecx, 1000000007
    div     rcx
    mov     eax, edx

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
