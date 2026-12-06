; LeetCode 2233. Maximum Product After K Increments
; int maximumProduct(int *nums, int numsSize, int k)
; 要让乘积最大，每次都应该把当前最小的元素加一。用最小堆模拟 k 次，
; 最后对 1e9+7 取模求积（中间乘法用 64 位）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 4
mpr_heap: resd 100000

section .text
global maximumProduct
maximumProduct:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    lea     rbx, [rel mpr_heap]
    mov     r12d, esi               ; n
    mov     r13d, edx               ; k

    xor     ecx, ecx
.copy:
    cmp     ecx, r12d
    jge     .copied
    mov     eax, dword [rdi + rcx*4]
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .copy

.copied:
    ; 建小顶堆
    mov     r14d, r12d
    shr     r14d, 1
    dec     r14d
.build:
    test    r14d, r14d
    js      .built
    mov     rdi, rbx
    mov     esi, r14d
    mov     edx, r12d
    call    min_sift
    dec     r14d
    jmp     .build

.built:
.inc_loop:
    test    r13d, r13d
    jz      .product
    inc     dword [rbx]
    mov     rdi, rbx
    xor     esi, esi
    mov     edx, r12d
    call    min_sift
    dec     r13d
    jmp     .inc_loop

.product:
    mov     r14, 1                  ; 乘积
    xor     r15d, r15d
.mul:
    cmp     r15d, r12d
    jge     .done
    movsxd  rax, dword [rbx + r15*4]
    imul    rax, r14
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     r14, rdx
    inc     r15d
    jmp     .mul
.done:
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; void min_sift(int *a, int start, int end)：小顶堆下沉，end 开区间
min_sift:
    mov     eax, esi
    mov     r8d, dword [rdi + rax*4]
.loop:
    lea     ecx, [rax*2 + 1]
    cmp     ecx, edx
    jge     .place
    lea     r9d, [rcx + 1]
    cmp     r9d, edx
    jge     .no_right
    mov     r10d, dword [rdi + rcx*4]
    cmp     dword [rdi + r9*4], r10d
    jge     .no_right
    mov     ecx, r9d
.no_right:
    mov     r9d, dword [rdi + rcx*4]
    cmp     r8d, r9d
    jle     .place
    mov     dword [rdi + rax*4], r9d
    mov     eax, ecx
    jmp     .loop
.place:
    mov     dword [rdi + rax*4], r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
