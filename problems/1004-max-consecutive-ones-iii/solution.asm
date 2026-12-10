; LeetCode 1004. Max Consecutive Ones III
; int longestOnes(int* nums, int numsSize, int k)
;
; 滑动窗口：窗口内 0 的个数不超过 k 时一直扩右端，超了就收缩左端。

section .text
global longestOnes
longestOnes:
    xor     eax, eax
    xor     ecx, ecx
    xor     r8d, r8d
    xor     r9d, r9d
.l:
    cmp     r9d, esi
    jge     .d
    movsxd  r10, r9d
    cmp     dword [rdi + r10*4], 0
    jne     .nz
    inc     ecx
.nz:
.sh:
    cmp     ecx, edx
    jle     .shd
    movsxd  r10, eax
    cmp     dword [rdi + r10*4], 0
    jne     .nz2
    dec     ecx
.nz2:
    inc     eax
    jmp     .sh
.shd:
    mov     r11d, r9d
    sub     r11d, eax
    inc     r11d
    cmp     r11d, r8d
    jle     .nx
    mov     r8d, r11d
.nx:
    inc     r9d
    jmp     .l
.d:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits