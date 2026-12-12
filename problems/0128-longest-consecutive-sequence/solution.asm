; LeetCode 128. Longest Consecutive Sequence
; int longestConsecutive(int *nums, int numsSize)
;
; 复制一份数组后排序，再线性扫描统计连续段长度（重复元素跳过）。

default rel

extern malloc
extern free
extern qsort

section .text

; int cmp_lc(const void *a, const void *b)
cmp_lc:
    mov     eax, [rdi]
    mov     ecx, [rsi]
    cmp     eax, ecx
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

global longestConsecutive
longestConsecutive:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jz      .zero

    imul    edi, r13d, 4
    call    malloc wrt ..plt
    mov     r14, rax

    xor     ecx, ecx
.cl:
    cmp     ecx, r13d
    jge     .cl2
    mov     eax, [r12 + rcx*4]
    mov     [r14 + rcx*4], eax
    inc     ecx
    jmp     .cl
.cl2:
    mov     rdi, r14
    mov     esi, r13d
    mov     edx, 4
    lea     rcx, [cmp_lc]
    call    qsort wrt ..plt

    mov     ebx, 1
    mov     ebp, 1
    mov     ecx, 1
.sl:
    cmp     ecx, r13d
    jge     .sd
    mov     edx, [r14 + rcx*4]
    mov     r8d, [r14 + rcx*4 - 4]
    cmp     edx, r8d
    je      .next
    lea     r9d, [r8d + 1]
    cmp     edx, r9d
    jne     .reset
    inc     ebp
    jmp     .chk
.reset:
    mov     ebp, 1
.chk:
    cmp     ebp, ebx
    jle     .next
    mov     ebx, ebp
.next:
    inc     ecx
    jmp     .sl
.sd:
    mov     rdi, r14
    call    free wrt ..plt
    mov     eax, ebx
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits