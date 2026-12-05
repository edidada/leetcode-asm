; LeetCode 1437. Check If All 1's Are at Least Length K Places Away
; bool kLengthApart(int *nums, int numsSize, int k)
; 记录上一个 1 的下标，若相邻两个 1 之间的 0 的个数小于 k 则返回 false。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global kLengthApart
kLengthApart:
    mov     r8d, -1                 ; index of previous 1
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, esi
    jge     .ok
    cmp     dword [rdi + rcx*4], 1
    jne     .next
    cmp     r8d, -1
    je      .set_last
    mov     eax, ecx
    sub     eax, r8d
    dec     eax                     ; 两个 1 之间的 0 的个数
    cmp     eax, edx
    jl      .false
.set_last:
    mov     r8d, ecx
.next:
    inc     ecx
    jmp     .loop

.ok:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
