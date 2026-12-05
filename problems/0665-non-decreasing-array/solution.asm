; LeetCode 665. Non-decreasing Array
; bool checkPossibility(int *nums, int numsSize)
; 最多允许修改一个元素，遇到下降时贪心选择修改位置。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 al

default rel

section .text
global checkPossibility
checkPossibility:
    xor     eax, eax                ; modifications
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .true
    mov     edx, dword [rdi + rcx*4 - 4]
    cmp     edx, dword [rdi + rcx*4]
    jle     .next

    inc     eax
    cmp     eax, 1
    jg      .false

    cmp     ecx, 2
    jl      .set_previous
    mov     r8d, dword [rdi + rcx*4 - 8]
    cmp     r8d, dword [rdi + rcx*4]
    jle     .set_previous

    mov     edx, dword [rdi + rcx*4 - 4]
    mov     dword [rdi + rcx*4], edx
    jmp     .next

.set_previous:
    mov     edx, dword [rdi + rcx*4]
    mov     dword [rdi + rcx*4 - 4], edx

.next:
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
