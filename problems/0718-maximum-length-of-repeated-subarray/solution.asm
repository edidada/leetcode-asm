; LeetCode 718. Maximum Length of Repeated Subarray
; int findLength(int *nums1, int nums1Size, int *nums2, int nums2Size)
;
; 两行滚动 DP：dp[j] 表示以当前元素对结尾的最长公共后缀长度。

default rel

section .bss
dp718: resd 2*1001

section .text

global findLength
findLength:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     ebx, esi
    mov     r13, rdx
    mov     ebp, ecx
    lea     r14, [dp718]
    xor     ecx, ecx
.z:
    cmp     ecx, 2002
    jge     .zd
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     eax, eax
    xor     r8d, r8d
.row:
    cmp     r8d, ebx
    jge     .done
    mov     r9d, r8d
    and     r9d, 1
    imul    r9, r9, 4004
    lea     r10, [r14 + r9]
    cmp     r9, 0
    jne     .p0
    lea     r11, [r14 + 4004]
    jmp     .cols
.p0:
    mov     r11, r14
.cols:
    xor     ecx, ecx
    mov     r9d, [r12 + r8*4]
.col:
    cmp     ecx, ebp
    jge     .cold
    mov     edx, [r13 + rcx*4]
    cmp     edx, r9d
    jne     .zero2
    mov     edx, [r11 + rcx*4]
    inc     edx
    mov     [r10 + rcx*4 + 4], edx
    cmp     edx, eax
    jle     .n2
    mov     eax, edx
    jmp     .n2
.zero2:
    mov     dword [r10 + rcx*4 + 4], 0
.n2:
    inc     ecx
    jmp     .col
.cold:
    inc     r8d
    jmp     .row
.done:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
