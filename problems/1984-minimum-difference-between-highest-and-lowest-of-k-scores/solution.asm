; LeetCode 1984. Minimum Difference Between Highest and Lowest of K Scores
; int minimumDifference(int *nums, int numsSize, int k)
; 排序后滑动长度为 k 的窗口，窗口首尾之差的最小值即答案。
;
; System V AMD64 ABI

default rel

section .text
global minimumDifference
minimumDifference:
    push    rbx
    mov     rbx, rdx
    call    sort_int
    mov     ecx, ebx
    dec     ecx
    mov     r8d, 0x7fffffff
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     r9d, ecx
    sub     r9d, ebx
    inc     r9d
    mov     r10d, dword [rdi + r9 * 4]
    sub     eax, r10d
    cmp     eax, r8d
    jge     .next
    mov     r8d, eax
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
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
