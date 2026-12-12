; LeetCode 1508. Range Sum of Sorted Subarray Sums
; int rangeSum(int* nums, int numsSize, int n, int left, int right)
;
; 生成所有子数组和，排序后取 [left, right] 区间并取模。

section .bss
ss1508: resd 500505

section .text
extern qsort
cmp1508:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jl      .lt
    jg      .gt
    xor     eax, eax
    ret
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret

global rangeSum
rangeSum:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi                ; n
    mov     [rsp], ecx               ; left
    mov     [rsp+4], r8d             ; right
    lea     r13, [rel ss1508]
    xor     r14d, r14d               ; 计数
    xor     ecx, ecx
.i:
    cmp     ecx, r12d
    jge     .id
    xor     r15d, r15d
    mov     edx, ecx
.j:
    cmp     edx, r12d
    jge     .jn
    movsxd  rax, edx
    add     r15d, [rbx + rax*4]
    movsxd  rax, r14d
    mov     [r13 + rax*4], r15d
    inc     r14d
    inc     edx
    jmp     .j
.jn:
    inc     ecx
    jmp     .i
.id:
    mov     rdi, r13
    movsxd  rsi, r14d
    mov     edx, 4
    lea     rcx, [rel cmp1508]
    call    qsort wrt ..plt

    mov     ecx, [rsp]
    dec     ecx                      ; left-1
    xor     r8d, r8d                 ; 和
    mov     r9d, 1000000007
.sm:
    cmp     ecx, [rsp+4]
    jge     .smd
    movsxd  rax, ecx
    mov     edx, [r13 + rax*4]
    add     r8d, edx
    mov     eax, r8d
    sub     eax, r9d
    cmp     r8d, r9d
    jl      .smn
    mov     r8d, eax
.smn:
    inc     ecx
    jmp     .sm
.smd:
    mov     eax, r8d
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
