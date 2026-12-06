; LeetCode 1502. Can Make Arithmetic Progression From Sequence
; bool canMakeArithmeticProgression(int *arr, int arrSize)
; 复制数组并排序，然后检查相邻差值是否全部相等。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 al

default rel

section .bss
align 4
ap_buffer:
    resd 1000

section .text
global canMakeArithmeticProgression
canMakeArithmeticProgression:
    lea     r8, [rel ap_buffer]

    ; 复制数组
    xor     ecx, ecx
.copy:
    cmp     ecx, esi
    jge     .sort_start
    mov     eax, dword [rdi + rcx*4]
    mov     dword [r8 + rcx*4], eax
    inc     ecx
    jmp     .copy

    ; 插入排序
.sort_start:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .check
    mov     eax, dword [r8 + rcx*4]
    mov     rdx, rcx
    dec     rdx
.inner:
    cmp     rdx, 0
    jl      .place
    mov     r9d, dword [r8 + rdx*4]
    cmp     r9d, eax
    jle     .place
    mov     dword [r8 + rdx*4 + 4], r9d
    dec     rdx
    jmp     .inner
.place:
    mov     dword [r8 + rdx*4 + 4], eax
    inc     ecx
    jmp     .outer

.check:
    cmp     esi, 2
    jl      .true
    mov     eax, dword [r8 + 4]
    sub     eax, dword [r8]         ; 公差
    mov     ecx, 2
.chk:
    cmp     ecx, esi
    jge     .true
    mov     edx, dword [r8 + rcx*4]
    sub     edx, dword [r8 + rcx*4 - 4]
    cmp     edx, eax
    jne     .false
    inc     ecx
    jmp     .chk

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
