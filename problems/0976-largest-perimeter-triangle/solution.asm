; LeetCode 976. Largest Perimeter Triangle
; int largestPerimeter(int *nums, int numsSize)
; 升序排序后从最大值往前枚举三元组，第一个满足两边之和大于第三边的就是最大周长。
;
; System V AMD64 ABI

default rel

section .text
global largestPerimeter
largestPerimeter:
    sub     rsp, 8
    call    sort_int
    add     rsp, 8
    mov     ecx, esi
    dec     ecx
.loop:
    cmp     ecx, 2
    jl      .none
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, dword [rdi + rcx * 4 - 4]
    mov     r9d, dword [rdi + rcx * 4 - 8]
    mov     r10d, edx
    add     r10d, r9d
    cmp     r10d, eax
    jg      .found
    dec     ecx
    jmp     .loop
.found:
    add     eax, edx
    add     eax, r9d
    ret
.none:
    xor     eax, eax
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
