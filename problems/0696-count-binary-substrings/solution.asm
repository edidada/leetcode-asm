; LeetCode 696. Count Binary Substrings
; int countBinarySubstrings(char *s)
; 统计相邻的 0/1 分组长度，每组与前一组的较小值贡献子串数。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countBinarySubstrings
countBinarySubstrings:
    xor     r9d, r9d
.find_end:
    cmp     byte [rdi + r9], 0
    je      .have_length
    inc     r9d
    jmp     .find_end

.have_length:
    test    r9d, r9d
    jz      .zero
    xor     eax, eax                ; answer
    xor     edx, edx                ; previous group length
    mov     r8d, 1                  ; current group length
    mov     ecx, 1                  ; index

.loop:
    cmp     ecx, r9d
    jge     .finish
    mov     r10b, byte [rdi + rcx]
    cmp     r10b, byte [rdi + rcx - 1]
    jne     .switch
    inc     r8d
    jmp     .next

.switch:
    mov     r10d, edx
    cmp     r10d, r8d
    cmovg   r10d, r8d
    add     eax, r10d
    mov     edx, r8d
    mov     r8d, 1

.next:
    inc     ecx
    jmp     .loop

.finish:
    mov     r10d, edx
    cmp     r10d, r8d
    cmovg   r10d, r8d
    add     eax, r10d
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
