; LeetCode 3663. Find the Least Frequent Digit
; int getLeastFrequentDigit(int n)
; 统计 0-9 的出现次数，在出现过的数字中找频率最小且数值最小的那个。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global getLeastFrequentDigit
getLeastFrequentDigit:
    sub     rsp, 40                 ; int counts[10]
    mov     r9d, edi                ; n
    mov     rdi, rsp
    xor     eax, eax
    mov     ecx, 10
    rep     stosd

    mov     eax, r9d
.digits:
    test    eax, eax
    jz      .find_min
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    inc     dword [rsp + rdx*4]
    jmp     .digits

.find_min:
    mov     r8d, 0x7fffffff         ; minimum frequency
    xor     ecx, ecx
.min_loop:
    cmp     ecx, 10
    jge     .find_digit
    mov     eax, dword [rsp + rcx*4]
    test    eax, eax
    jz      .min_next
    cmp     eax, r8d
    jge     .min_next
    mov     r8d, eax
.min_next:
    inc     ecx
    jmp     .min_loop

.find_digit:
    xor     ecx, ecx
.digit_loop:
    cmp     ecx, 10
    jge     .fallback
    mov     eax, dword [rsp + rcx*4]
    cmp     eax, r8d
    je      .found
    inc     ecx
    jmp     .digit_loop

.found:
    mov     eax, ecx
    add     rsp, 40
    ret

.fallback:
    xor     eax, eax
    add     rsp, 40
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
