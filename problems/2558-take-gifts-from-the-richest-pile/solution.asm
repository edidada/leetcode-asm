; LeetCode 2558. Take Gifts From the Richest Pile
; long long pickGifts(int *gifts, int giftsSize, int k)
; 每轮取最大的一堆并替换为它的整数平方根，最大值降到 1 后提前结束累加。
;
; System V AMD64 ABI

default rel

section .text
global pickGifts
pickGifts:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
.round:
    cmp     r13d, 0
    jle     .sum_setup
    xor     eax, eax
    mov     ecx, -2147483648
    xor     r8d, r8d
    xor     r9d, r9d
.find_max:
    cmp     r8d, r12d
    jge     .have_max
    mov     r10d, dword [rbx + r8 * 4]
    cmp     r10d, ecx
    jle     .fm_next
    mov     ecx, r10d
    mov     r9d, r8d
.fm_next:
    inc     r8d
    jmp     .find_max
.have_max:
    cmp     ecx, 1
    jle     .sum_setup
    mov     ebp, r9d
    mov     edi, ecx
    call    isqrt
    mov     dword [rbx + rbp * 4], eax
    dec     r13d
    jmp     .round
.sum_setup:
    xor     rax, rax
    xor     ecx, ecx
.sum:
    cmp     ecx, r12d
    jge     .done
    movsxd  rdx, dword [rbx + rcx * 4]
    add     rax, rdx
    inc     ecx
    jmp     .sum
.done:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

isqrt:
    xor     eax, eax
    xor     r8d, r8d
    mov     r9d, 46341
.bs:
    cmp     r8d, r9d
    jge     .isdone
    mov     r10d, r8d
    add     r10d, r9d
    sar     r10d, 1
    mov     r11, r10
    imul    r11, r10
    cmp     r11, rdi
    jg      .lower
    mov     eax, r10d
    mov     r8d, r10d
    inc     r8d
    jmp     .bs
.lower:
    mov     r9d, r10d
    jmp     .bs
.isdone:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
