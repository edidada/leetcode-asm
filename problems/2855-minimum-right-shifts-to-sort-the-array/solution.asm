; LeetCode 2855. Minimum Right Shifts to Sort the Array
; int minimumRightShifts(int* nums, int numsSize)
;
; 右移能排好序的要求：数组是「循环有序」的，即恰有一个下降点。

section .text
global minimumRightShifts
minimumRightShifts:
    xor     r8d, r8d                ; 下降点个数
    xor     r9d, r9d                ; 下降点下标
    mov     ecx, 0
.l:
    mov     eax, ecx
    inc     eax
    cmp     eax, esi
    jge     .ld
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    cmp     edx, [rdi + rax*4 + 4]
    jle     .nx
    inc     r8d
    mov     r9d, ecx
.nx:
    inc     ecx
    jmp     .l
.ld:
    cmp     r8d, 0
    je      .zero
    cmp     r8d, 1
    jne     .bad
    ; 还需要首元素大于末元素，才可能靠右移排好序
    mov     eax, [rdi]
    movsxd  rdx, esi
    cmp     eax, [rdi + rdx*4 - 4]
    jle     .bad
    mov     eax, esi
    dec     eax
    sub     eax, r9d
    ret
.zero:
    xor     eax, eax
    ret
.bad:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
