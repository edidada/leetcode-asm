; LeetCode 324. Wiggle Sort II
; void wiggleSort(int *nums, int numsSize)
;
; 计数排序（值域 0..5000）后，前半段从中间往前填偶数位、后半段从末尾往前填奇数位。

default rel

section .bss
align 4
cnt324: resd 5002
tmp324: resd 5002

section .text

global wiggleSort
wiggleSort:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel cnt324]
    lea     r15, [rel tmp324]

    xor     ecx, ecx
.zc:
    cmp     ecx, 5001
    jge     .zc_done
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .zc
.zc_done:
    xor     ebx, ebx
.count:
    cmp     ebx, r13d
    jge     .count_done
    movsxd  rax, ebx
    mov     edx, [r12 + rax*4]
    inc     dword [r14 + rdx*4]
    inc     ebx
    jmp     .count
.count_done:
    xor     ebx, ebx
    xor     ecx, ecx
.fill:
    cmp     ecx, 5001
    jge     .fill_done
    mov     eax, [r14 + rcx*4]
.fill_k:
    cmp     eax, 0
    jle     .fill_next
    mov     [r15 + rbx*4], ecx
    inc     ebx
    dec     eax
    jmp     .fill_k
.fill_next:
    inc     ecx
    jmp     .fill
.fill_done:
    mov     r10d, r13d
    inc     r10d
    shr     r10d, 1
    mov     ebp, r10d
    dec     ebp
    xor     ebx, ebx
.even:
    cmp     ebp, 0
    jl      .even_done
    mov     eax, [r15 + rbp*4]
    mov     [r12 + rbx*4], eax
    add     ebx, 2
    dec     ebp
    jmp     .even
.even_done:
    mov     ebp, r13d
    dec     ebp
    mov     ebx, 1
.odd:
    cmp     ebp, r10d
    jl      .odd_done
    mov     edx, [r15 + rbp*4]
    mov     [r12 + rbx*4], edx
    add     ebx, 2
    dec     ebp
    jmp     .odd
.odd_done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret