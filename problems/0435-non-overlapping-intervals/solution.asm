; LeetCode 435. Non-overlapping Intervals
; int eraseOverlapIntervals(int **intervals, int intervalsSize, int *intervalsColSize)
; 按区间右端点升序排序，贪心选择不重叠区间，其余都需要删除。
;
; System V AMD64 ABI: rdi = intervals, esi = n, rdx = colSize, 返回值 eax

default rel

section .text
global eraseOverlapIntervals
eraseOverlapIntervals:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    cmp     r13d, 1
    jle     .zero
    mov     ebx, 1
.outer:
    cmp     ebx, r13d
    jge     .sorted
    mov     r14, [r12 + rbx*8]
    mov     r15d, ebx
    dec     r15d
.inner:
    test    r15d, r15d
    js      .place
    mov     rax, [r12 + r15*8]
    mov     eax, [rax + 4]
    cmp     eax, [r14 + 4]
    jle     .place
    mov     rdx, [r12 + r15*8]
    mov     rcx, r15
    inc     rcx
    mov     [r12 + rcx*8], rdx
    dec     r15d
    jmp     .inner
.place:
    mov     ecx, r15d
    inc     ecx
    movsxd  rcx, ecx
    mov     [r12 + rcx*8], r14
    inc     ebx
    jmp     .outer
.sorted:
    mov     rax, [r12]
    mov     r14d, [rax + 4]
    xor     r15d, r15d
    mov     ebx, 1
.count:
    cmp     ebx, r13d
    jge     .done
    mov     rdx, [r12 + rbx*8]
    mov     eax, [rdx]
    cmp     eax, r14d
    jl      .overlap
    mov     eax, [rdx + 4]
    mov     r14d, eax
    jmp     .next
.overlap:
    inc     r15d
.next:
    inc     ebx
    jmp     .count
.done:
    mov     eax, r15d
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits