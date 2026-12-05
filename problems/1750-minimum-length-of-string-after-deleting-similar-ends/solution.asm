; LeetCode 1750. Minimum Length of String After Deleting Similar Ends
; int minimumLength(char *s)
; 双指针从两端删除相同字符，直到两端字符不同或指针相遇。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global minimumLength
minimumLength:
    xor     ecx, ecx
.length_loop:
    cmp     byte [rdi + rcx], 0
    je      .length_done
    inc     ecx
    jmp     .length_loop

.length_done:
    dec     ecx                     ; right = length - 1
    xor     eax, eax                ; left = 0

.outer:
    cmp     eax, ecx
    jge     .finish
    mov     dl, byte [rdi + rax]
    cmp     dl, byte [rdi + rcx]
    jne     .finish

.delete_left:
    cmp     eax, ecx
    jg      .delete_right
    cmp     byte [rdi + rax], dl
    jne     .delete_right
    inc     eax
    jmp     .delete_left

.delete_right:
    cmp     eax, ecx
    jg      .outer
    cmp     byte [rdi + rcx], dl
    jne     .outer
    dec     ecx
    jmp     .delete_right

.finish:
    cmp     eax, ecx
    jg      .empty
    sub     ecx, eax
    lea     eax, [rcx + 1]
    ret

.empty:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
