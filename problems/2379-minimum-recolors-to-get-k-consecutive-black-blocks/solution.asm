; LeetCode 2379. Minimum Recolors to Get K Consecutive Black Blocks
; int minimumRecolors(char *blocks, int k)
; 在长度为 k 的滑动窗口内统计白色块 W 的数量，取最小值。
;
; System V AMD64 ABI: rdi = blocks, esi = k, 返回值 eax

default rel

section .text
global minimumRecolors
minimumRecolors:
    xor     r8d, r8d                ; length of blocks
.len:
    cmp     byte [rdi + r8], 0
    je      .len_done
    inc     r8d
    jmp     .len

.len_done:
    test    r8d, r8d
    jz      .zero_ret

    xor     ecx, ecx                ; window right edge / index
    xor     eax, eax                ; whites in first window

.first:
    cmp     ecx, esi
    jge     .first_done
    cmp     ecx, r8d
    jge     .first_done
    cmp     byte [rdi + rcx], 'W'
    jne     .f_next
    inc     eax
.f_next:
    inc     ecx
    jmp     .first

.first_done:
    mov     r9d, eax                ; best

.slide:
    cmp     ecx, r8d
    jge     .done
    mov     edx, ecx
    sub     edx, esi
    cmp     byte [rdi + rdx], 'W'
    jne     .add
    dec     eax
.add:
    cmp     byte [rdi + rcx], 'W'
    jne     .update
    inc     eax
.update:
    cmp     eax, r9d
    jge     .s_next
    mov     r9d, eax
.s_next:
    inc     ecx
    jmp     .slide

.done:
    mov     eax, r9d
    ret

.zero_ret:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
