; LeetCode 2560. House Robber IV
; int minCapability(int* nums, int numsSize, int k)
;
; 二分「能力值」capacity：贪心统计在只能偷 nums[i] <= capacity 的房子时，
; 最多能不挨着偷多少间，数量 >= k 即可行。

section .text
global minCapability
minCapability:
    push    rbx
    push    r12
    push    r13
    push    r14
    mov     rbx, rdi
    mov     r12d, esi               ; n
    mov     r13d, edx               ; k
    ; lo = min, hi = max
    mov     r8d, [rbx]
    mov     r9d, [rbx]
    xor     ecx, ecx
.mm:
    cmp     ecx, r12d
    jge     .mmd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    cmp     edx, r8d
    jge     .m1
    mov     r8d, edx
.m1:
    cmp     edx, r9d
    jle     .m2
    mov     r9d, edx
.m2:
    inc     ecx
    jmp     .mm
.mmd:
.bs:
    cmp     r8d, r9d
    jge     .bsd
    mov     r10d, r8d
    add     r10d, r9d
    shr     r10d, 1                 ; mid
    ; 贪心计数
    xor     r14d, r14d              ; cnt
    xor     ecx, ecx                ; i
.cnt:
    cmp     ecx, r12d
    jge     .cntd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    cmp     edx, r10d
    jg      .skip
    inc     r14d
    add     ecx, 2
    jmp     .cnt
.skip:
    inc     ecx
    jmp     .cnt
.cntd:
    cmp     r14d, r13d
    jge     .high
    lea     r8d, [r10 + 1]
    jmp     .bs
.high:
    mov     r9d, r10d
    jmp     .bs
.bsd:
    mov     eax, r8d
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
