; LeetCode 2644. Maximum Difference by Remapping a Digit
; int minMaxDifference(int num)
; 最大数：把第一个非 9 的数字（按数值）全部改成 9；最小数：把首位数字（按数值）全部改成 0。
;
; System V AMD64 ABI

default rel

section .bss
align 4
mm_digits:
    resd 16

section .text
global minMaxDifference
minMaxDifference:
    push    rbx
    lea     r8, [rel mm_digits]
    mov     eax, edi
    mov     ecx, 8
.extract:
    test    ecx, ecx
    jl      .sig_setup
    xor     edx, edx
    mov     r9d, 10
    div     r9d
    mov     dword [r8 + rcx * 4], edx
    dec     ecx
    jmp     .extract
.sig_setup:
    xor     ecx, ecx
.sig_find:
    cmp     ecx, 8
    jge     .sig_done
    cmp     dword [r8 + rcx * 4], 0
    jne     .sig_done
    inc     ecx
    jmp     .sig_find
.sig_done:
    mov     r9d, ecx
    mov     r11d, dword [r8 + rcx * 4]
    mov     r10d, -1
.max_loop:
    cmp     ecx, 9
    jge     .mb_setup
    mov     edx, dword [r8 + rcx * 4]
    cmp     edx, 9
    je      .max_next
    mov     r10d, edx
    jmp     .mb_setup
.max_next:
    inc     ecx
    jmp     .max_loop
.mb_setup:
    xor     eax, eax
    mov     ecx, r9d
.mb:
    cmp     ecx, 9
    jge     .mb_done
    mov     edx, dword [r8 + rcx * 4]
    cmp     edx, r10d
    jne     .mb_store
    mov     edx, 9
.mb_store:
    imul    eax, eax, 10
    add     eax, edx
    inc     ecx
    jmp     .mb
.mb_done:
    mov     ebx, eax
    xor     eax, eax
    mov     ecx, r9d
.mn:
    cmp     ecx, 9
    jge     .mn_done
    mov     edx, dword [r8 + rcx * 4]
    cmp     edx, r11d
    jne     .mn_store
    xor     edx, edx
.mn_store:
    imul    eax, eax, 10
    add     eax, edx
    inc     ecx
    jmp     .mn
.mn_done:
    sub     eax, ebx
    neg     eax
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
