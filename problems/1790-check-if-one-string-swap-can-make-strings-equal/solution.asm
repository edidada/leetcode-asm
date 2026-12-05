; LeetCode 1790. Check if One String Swap Can Make Strings Equal
; bool areAlmostEqual(char *s1, char *s2)
; 记录不匹配位置。0 个不匹配直接成功；恰好 2 个时检查字符是否交叉相等。
;
; System V AMD64 ABI: rdi = s1, rsi = s2, 返回值 eax

default rel

section .text
global areAlmostEqual
areAlmostEqual:
    xor     eax, eax                ; mismatch count
    mov     r8d, -1                 ; first mismatch index
    mov     r9d, -1                 ; second mismatch index
    xor     ecx, ecx                ; i = 0

.scan:
    mov     dl, byte [rdi + rcx]
    mov     r10b, byte [rsi + rcx]
    cmp     dl, r10b
    jne     .mismatch
    test    dl, dl
    jz      .scan_done
    inc     ecx
    jmp     .scan

.mismatch:
    test    dl, dl
    jz      .false
    test    r10b, r10b
    jz      .false
    inc     eax
    cmp     eax, 1
    jne     .second
    mov     r8d, ecx
    jmp     .next

.second:
    cmp     eax, 2
    jne     .false
    mov     r9d, ecx

.next:
    inc     ecx
    jmp     .scan

.scan_done:
    test    eax, eax
    jz      .true
    cmp     eax, 2
    jne     .false
    mov     dl, byte [rdi + r8]
    cmp     dl, byte [rsi + r9]
    jne     .false
    mov     dl, byte [rdi + r9]
    cmp     dl, byte [rsi + r8]
    jne     .false

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
