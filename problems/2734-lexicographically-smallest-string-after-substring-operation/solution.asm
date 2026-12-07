; LeetCode 2734. Lexicographically Smallest String After Substring Operation
; char *smallestString(char *s)
; 找到第一个非 'a' 字符，从它开始连续递减，直到遇到 'a' 或串尾。
; 若全是 'a'，把最后一个字符改成 'z'。原地修改并返回原指针。
;
; System V AMD64 ABI: rdi = s，返回值 rax

default rel

section .text
global smallestString
smallestString:
    mov     rax, rdi
    xor     ecx, ecx

.find:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .all_a
    cmp     dl, 'a'
    jne     .decrement
    inc     ecx
    jmp     .find

.decrement:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    cmp     dl, 'a'
    je      .done
    dec     byte [rdi + rcx]
    inc     ecx
    jmp     .decrement

.all_a:
    test    ecx, ecx
    jz      .done
    dec     ecx
    mov     byte [rdi + rcx], 'z'
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
