; LeetCode 3309. Maximum Possible Number by Binary Concatenation
; int maxGoodNumber(int *nums, int numsSize)
; nums 固定 3 个元素，枚举 6 种排列，按顺序拼接二进制表示取最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .rodata
align 1
perms3309:
    db 0, 1, 2, 0, 0, 0, 0, 0
    db 0, 2, 1, 0, 0, 0, 0, 0
    db 1, 0, 2, 0, 0, 0, 0, 0
    db 1, 2, 0, 0, 0, 0, 0, 0
    db 2, 0, 1, 0, 0, 0, 0, 0
    db 2, 1, 0, 0, 0, 0, 0, 0

section .text
global maxGoodNumber
maxGoodNumber:
    push    rbx
    push    r12
    push    r13
    mov     r13, rdi                ; nums
    lea     r12, [rel perms3309]
    xor     r9d, r9d                ; best
    xor     r10d, r10d              ; 排列下标
.perm:
    cmp     r10d, 6
    jge     .done
    lea     rdx, [r12 + r10*8]
    xor     r11d, r11d              ; 拼接结果
    xor     r8d, r8d                ; j
.inner:
    cmp     r8d, 3
    jge     .next_perm
    movzx   eax, byte [rdx + r8]
    mov     ebx, dword [r13 + rax*4]
    mov     eax, ebx
    xor     ecx, ecx                ; 二进制位数
.bl:
    test    eax, eax
    jz      .shift
    shr     eax, 1
    inc     ecx
    jmp     .bl
.shift:
    mov     eax, r11d
    shl     eax, cl
    or      eax, ebx
    mov     r11d, eax
    inc     r8d
    jmp     .inner
.next_perm:
    cmp     r11d, r9d
    jle     .np
    mov     r9d, r11d
.np:
    inc     r10d
    jmp     .perm
.done:
    mov     eax, r9d
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
