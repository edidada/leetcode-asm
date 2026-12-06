; LeetCode 1103. Distribute Candies to People
; int *distributeCandies(int candies, int num_people, int *returnSize)
; 按 1,2,3,... 递增发放，剩余不足时全部给出，用取模把序号映射到人。
;
; System V AMD64 ABI

default rel

section .bss
align 4
dc_res:
    resd 1001

section .text
global distributeCandies
distributeCandies:
    push    rbp
    lea     r8, [rel dc_res]
    mov     r9, rdx
    mov     dword [r9], esi
    xor     ecx, ecx
.clr:
    cmp     ecx, esi
    jge     .clr_done
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .clr
.clr_done:
    mov     ebp, edi
    mov     r10d, 1
    xor     ecx, ecx
.loop:
    test    ebp, ebp
    jle     .done
    mov     r11d, r10d
    cmp     r11d, ebp
    jle     .have_g
    mov     r11d, ebp
.have_g:
    mov     eax, ecx
    xor     edx, edx
    div     esi
    add     dword [r8 + rdx * 4], r11d
    sub     ebp, r11d
    inc     r10d
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r8
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
