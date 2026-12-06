; LeetCode 2578. Split With Minimum Sum
; int splitNum(int num)
; 把数字位升序排序后交替分配给两个数，得到和最小的拆分。
;
; System V AMD64 ABI

default rel

section .bss
align 4
ss_digits:
    resd 16

section .text
global splitNum
splitNum:
    lea     r8, [rel ss_digits]
    mov     eax, edi
    xor     ecx, ecx
.extract:
    test    eax, eax
    jz      .sort_setup
    xor     edx, edx
    mov     r9d, 10
    div     r9d
    mov     dword [r8 + rcx * 4], edx
    inc     ecx
    jmp     .extract
.sort_setup:
    mov     esi, ecx
    mov     rdi, r8
    sub     rsp, 8
    call    sort_int
    add     rsp, 8
    xor     eax, eax
    xor     edx, edx
    xor     ecx, ecx
.build:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx * 4]
    mov     r9d, ecx
    and     r9d, 1
    jz      .to_a
    imul    edx, edx, 10
    add     edx, r8d
    jmp     .next
.to_a:
    imul    eax, eax, 10
    add     eax, r8d
.next:
    inc     ecx
    jmp     .build
.done:
    add     eax, edx
    ret

sort_int:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx * 4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rdi + rdx * 4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rdi + rdx * 4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    mov     r9d, edx
    inc     r9d
    mov     dword [rdi + r9 * 4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
