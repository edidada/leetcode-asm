; LeetCode 3456. Find Special Substring of Length K
; bool hasSpecialSubstring(char *s, int k)
; 扫描每个极大相同字符连续段，若存在长度恰好为 k 的段则返回真。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 al

default rel

section .text
global hasSpecialSubstring
hasSpecialSubstring:
    mov     r8d, esi                ; k
    xor     ecx, ecx                ; 当前扫描位置

.run_start:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    je      .false
    mov     r9d, ecx                ; 段起点

.count:
    movzx   edx, byte [rdi + rcx]
    cmp     edx, eax
    jne     .run_end
    inc     ecx
    jmp     .count

.run_end:
    mov     edx, ecx
    sub     edx, r9d                ; 段长度
    cmp     edx, r8d
    je      .true
    jmp     .run_start

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
