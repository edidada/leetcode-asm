; LeetCode 1331. Rank Transform of an Array
; int *arrayRankTransform(int *arr, int arrSize, int *returnSize)
; 复制数组排序去重得到有序唯一序列，再对每个原值二分查找其 1-based 名次。
;
; System V AMD64 ABI

default rel

section .bss
align 4
ar_sorted:
    resd 100001
ar_res:
    resd 100001

section .text
global arrayRankTransform
arrayRankTransform:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     dword [r14], r13d
    lea     rbx, [rel ar_sorted]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .copy_done
    mov     eax, dword [r12 + rcx * 4]
    mov     dword [rbx + rcx * 4], eax
    inc     ecx
    jmp     .copy
.copy_done:
    mov     rdi, rbx
    mov     esi, r13d
    call    sort_int
    xor     ecx, ecx
    xor     r15d, r15d
.dedup:
    cmp     ecx, r13d
    jge     .dedup_done
    mov     eax, dword [rbx + rcx * 4]
    test    r15d, r15d
    jz      .store
    mov     edx, r15d
    dec     edx
    cmp     eax, dword [rbx + rdx * 4]
    je      .dskip
.store:
    mov     dword [rbx + r15 * 4], eax
    inc     r15d
.dskip:
    inc     ecx
    jmp     .dedup
.dedup_done:
    lea     r8, [rel ar_res]
    xor     ecx, ecx
.out_loop:
    cmp     ecx, r13d
    jge     .done
    mov     eax, dword [r12 + rcx * 4]
    xor     edx, edx
    mov     r9d, r15d
    dec     r9d
.bs:
    cmp     edx, r9d
    jg      .bs_miss
    mov     r10d, edx
    add     r10d, r9d
    sar     r10d, 1
    mov     r11d, dword [rbx + r10 * 4]
    cmp     r11d, eax
    je      .bs_hit
    jl      .bs_right
    mov     r9d, r10d
    dec     r9d
    jmp     .bs
.bs_right:
    mov     edx, r10d
    inc     edx
    jmp     .bs
.bs_hit:
    inc     r10d
    mov     dword [r8 + rcx * 4], r10d
    jmp     .next_i
.bs_miss:
    mov     dword [r8 + rcx * 4], 0
.next_i:
    inc     ecx
    jmp     .out_loop
.done:
    mov     rax, r8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

sort_int:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rdi + rdx * 4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rdi + rdx * 4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    mov     r9d, edx
    inc     r9d
    mov     dword [rdi + r9 * 4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
