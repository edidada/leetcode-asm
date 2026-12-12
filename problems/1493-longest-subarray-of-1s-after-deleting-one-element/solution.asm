; LeetCode 1493. Longest Subarray of 1's After Deleting One Element
; int longestSubarray(int* nums, int numsSize)
;
; 滑动窗口维护"至多含 1 个 0"的最长区间，答案再减 1（删掉那个元素）。

section .text
global longestSubarray
longestSubarray:
    push    rbx
    push    r12
    mov     rbx, rdi
    mov     r12d, esi
    xor     r8d, r8d                 ; l
    xor     r9d, r9d                 ; 0 的个数
    xor     r10d, r10d               ; 最长窗口
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .dn
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    test    edx, edx
    jnz     .sw
    inc     r9d
.sw:
    cmp     r9d, 1
    jle     .swd
    movsxd  rax, r8d
    cmp     dword [rbx + rax*4], 0
    jne     .swn
    dec     r9d
.swn:
    inc     r8d
    jmp     .sw
.swd:
    mov     eax, ecx
    sub     eax, r8d
    inc     eax
    cmp     eax, r10d
    jle     .nx
    mov     r10d, eax
.nx:
    inc     ecx
    jmp     .l
.dn:
    mov     eax, r10d
    dec     eax
    cmp     eax, 0
    jge     .ret
    xor     eax, eax
.ret:
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
