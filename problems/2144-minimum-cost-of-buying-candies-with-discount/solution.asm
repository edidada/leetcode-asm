; LeetCode 2144. Minimum Cost of Buying Candies With Discount
; int minimumCost(int *cost, int costSize)
; 降序排列后每买两颗最贵的就免费拿一颗，即跳过每组第三个。
;
; System V AMD64 ABI

default rel

section .text
global minimumCost
minimumCost:
    sub     rsp, 8
    call    sort_int
    add     rsp, 8
    mov     ecx, esi
    dec     ecx
    xor     eax, eax
    xor     edx, edx
.loop:
    cmp     ecx, 0
    jl      .done
    cmp     edx, 2
    jne     .add
    xor     edx, edx
    jmp     .next
.add:
    add     eax, dword [rdi + rcx * 4]
    inc     edx
.next:
    dec     ecx
    jmp     .loop
.done:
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
