; LeetCode 3627. Maximum Median Sum of Subsequences of Size 3
; long long maximumMedianSum(int *nums, int numsSize)
; 排序后每个三元组取一个中位数。最优贪心：
; 丢掉最小的 n/3 个元素作为每组的最小值，随后从下标 n/3 开始每隔一个取一个，
; 这些元素就是各组的中位数，把它们相加即为最大中位数之和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
; 升序排序：rdi = a, esi = n
sift_int:
    lea     eax, [r9 + r9 + 1]
    cmp     eax, r10d
    jge     .done
    lea     edx, [rax + 1]
    cmp     edx, r10d
    jge     .cmp
    mov     ecx, [rdi + rax*4]
    mov     r11d, [rdi + rdx*4]
    cmp     ecx, r11d
    jge     .cmp
    mov     eax, edx
.cmp:
    mov     ecx, [rdi + rax*4]
    mov     edx, [rdi + r9*4]
    cmp     edx, ecx
    jge     .done
    mov     [rdi + r9*4], ecx
    mov     [rdi + rax*4], edx
    mov     r9d, eax
    jmp     sift_int
.done:
    ret

sort_ints:
    push    rbx
    mov     r8d, esi
    shr     r8d, 1
    dec     r8d
.build:
    test    r8d, r8d
    js      .prep
    mov     r9d, r8d
    mov     r10d, esi
    call    sift_int
    dec     r8d
    jmp     .build
.prep:
    mov     r8d, esi
    dec     r8d
.extract:
    test    r8d, r8d
    jle     .done
    mov     eax, [rdi]
    mov     ecx, [rdi + r8*4]
    mov     [rdi], ecx
    mov     [rdi + r8*4], eax
    xor     r9d, r9d
    mov     r10d, r8d
    call    sift_int
    dec     r8d
    jmp     .extract
.done:
    pop     rbx
    ret

global maximumMedianSum
maximumMedianSum:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12d, esi               ; n
    mov     r13, rdi                ; nums

    mov     rdi, r13
    mov     esi, r12d
    call    sort_ints

    mov     eax, r12d
    xor     edx, edx
    mov     ecx, 3
    div     ecx
    mov     ecx, eax                ; i = n/3
    xor     r14, r14                ; 答案

.loop:
    cmp     ecx, r12d
    jge     .done
    movsxd  rax, dword [r13 + rcx*4]
    add     r14, rax
    add     ecx, 2
    jmp     .loop
.done:
    mov     rax, r14

    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
