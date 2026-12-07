; LeetCode 2712. Minimum Cost to Make All Characters Equal
; long long minimumCost(char *s)
; 相邻字符不同时，可以选择翻转左侧或右侧；代价取 min(i, n-i)。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .text
global minimumCost
minimumCost:
    xor     ecx, ecx
.find_end:
    cmp     byte [rdi + rcx], 0
    je      .have_len
    inc     ecx
    jmp     .find_end
.have_len:
    xor     eax, eax                ; total cost
    mov     edx, 1                  ; i
.loop:
    cmp     edx, ecx
    jge     .done
    mov     r8b, byte [rdi + rdx]
    cmp     r8b, byte [rdi + rdx - 1]
    je      .next
    mov     r9d, edx                ; min(i, n-i)
    mov     r10d, ecx
    sub     r10d, edx
    cmp     r10d, r9d
    cmovl   r9d, r10d
    add     rax, r9
.next:
    inc     edx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
