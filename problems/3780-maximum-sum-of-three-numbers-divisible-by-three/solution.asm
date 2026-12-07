; LeetCode 3780. Maximum Sum of Three Numbers Divisible by Three
; int maxSumDivThree(int *nums, int numsSize)
; 按余数维护每类最大的三个元素，再枚举 (0,0,0)/(1,1,1)/(2,2,2)/(0,1,2) 四种组合取最大和。
;
; System V AMD64 ABI

default rel

section .bss
align 8
dv_top:
    resd 9

section .text
global maxSumDivThree
maxSumDivThree:
    push    rbx
    lea     r8, [rel dv_top]
    xor     ecx, ecx
.zero:
    cmp     ecx, 9
    jge     .scan_setup
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.scan_setup:
    xor     ecx, ecx
.scan_loop:
    cmp     ecx, esi
    jge     .combos
    mov     r9d, dword [rdi + rcx * 4]
    mov     eax, r9d
    xor     edx, edx
    mov     r10d, 3
    div     r10d
    imul    edx, edx, 12
    lea     rbx, [r8 + rdx]
    xor     r10d, r10d
.find:
    cmp     r10d, 3
    jge     .next
    cmp     dword [rbx + r10 * 4], r9d
    jl      .found
    inc     r10d
    jmp     .find
.found:
    mov     r11d, 2
.shift:
    cmp     r11d, r10d
    jle     .put
    mov     eax, dword [rbx + r11 * 4 - 4]
    mov     dword [rbx + r11 * 4], eax
    dec     r11d
    jmp     .shift
.put:
    mov     dword [rbx + r10 * 4], r9d
.next:
    inc     ecx
    jmp     .scan_loop
.combos:
    xor     eax, eax
    mov     edx, dword [r8]
    mov     ecx, dword [r8 + 4]
    mov     r9d, dword [r8 + 8]
    test    edx, edx
    jz      .c1
    test    ecx, ecx
    jz      .c1
    test    r9d, r9d
    jz      .c1
    add     edx, ecx
    add     edx, r9d
    mov     eax, edx
.c1:
    mov     edx, dword [r8 + 12]
    mov     ecx, dword [r8 + 16]
    mov     r9d, dword [r8 + 20]
    test    edx, edx
    jz      .c2
    test    ecx, ecx
    jz      .c2
    test    r9d, r9d
    jz      .c2
    add     edx, ecx
    add     edx, r9d
    cmp     edx, eax
    jle     .c2
    mov     eax, edx
.c2:
    mov     edx, dword [r8 + 24]
    mov     ecx, dword [r8 + 28]
    mov     r9d, dword [r8 + 32]
    test    edx, edx
    jz      .c3
    test    ecx, ecx
    jz      .c3
    test    r9d, r9d
    jz      .c3
    add     edx, ecx
    add     edx, r9d
    cmp     edx, eax
    jle     .c3
    mov     eax, edx
.c3:
    mov     edx, dword [r8]
    mov     ecx, dword [r8 + 12]
    mov     r9d, dword [r8 + 24]
    test    edx, edx
    jz      .done
    test    ecx, ecx
    jz      .done
    test    r9d, r9d
    jz      .done
    add     edx, ecx
    add     edx, r9d
    cmp     edx, eax
    jle     .done
    mov     eax, edx
.done:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
