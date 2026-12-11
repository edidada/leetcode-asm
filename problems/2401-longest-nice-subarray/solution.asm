; LeetCode 2401. Longest Nice Subarray
; int longestNiceSubarray(int* nums, int numsSize)
;
; 窗口内所有元素两两 AND 为 0，等价于窗口内所有元素按位 OR 结果中没有任何一位重复出现。
; 滑动窗口维护 OR 掩码即可。

section .text
global longestNiceSubarray
longestNiceSubarray:
    push    rbx
    xor     eax, eax                ; best
    xor     r8d, r8d                ; mask
    xor     r9d, r9d                ; left
    xor     r10d, r10d              ; right
.l:
    cmp     r10d, esi
    jge     .ld
    movsxd  r11, r10d
    mov     edx, [rdi + r11*4]      ; v
.w:
    mov     ecx, r8d
    and     ecx, edx
    jz      .wd
    movsxd  r11, r9d
    mov     ecx, [rdi + r11*4]
    xor     r8d, ecx                ; 移出左端
    inc     r9d
    jmp     .w
.wd:
    or      r8d, edx
    mov     ecx, r10d
    sub     ecx, r9d
    inc     ecx                     ; 窗口长度
    cmp     ecx, eax
    jle     .nx
    mov     eax, ecx
.nx:
    inc     r10d
    jmp     .l
.ld:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
