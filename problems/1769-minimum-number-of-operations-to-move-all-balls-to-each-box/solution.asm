; LeetCode 1769. Minimum Number of Operations to Move All Balls to Each Box
; int *minOperations(char *boxes, int *returnSize)
; 两次扫描：从左到右累计左侧球数并加上左侧球到当前位置的距离；
; 再从右到左累计右侧球数并累加右侧贡献。
;
; System V AMD64 ABI: rdi = boxes, rsi = returnSize, 返回值 rax

default rel

section .bss
align 4
boxes_ops:
    resd 2005

section .text
global minOperations
minOperations:
    xor     ecx, ecx                ; 字符串长度
.strlen:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .strlen
.len_done:
    mov     dword [rsi], ecx
    lea     r8, [rel boxes_ops]

    ; 左侧贡献
    xor     r9d, r9d                ; 左侧球数
    xor     r10d, r10d              ; 左侧距离和
    xor     eax, eax
.left:
    cmp     eax, ecx
    jge     .right_init
    add     r10d, r9d
    mov     dword [r8 + rax*4], r10d
    cmp     byte [rdi + rax], '1'
    jne     .left_next
    inc     r9d
.left_next:
    inc     eax
    jmp     .left

    ; 右侧贡献
.right_init:
    xor     r9d, r9d
    xor     r10d, r10d
    mov     eax, ecx
    dec     eax
.right:
    test    eax, eax
    js      .done
    add     r10d, r9d
    add     dword [r8 + rax*4], r10d
    cmp     byte [rdi + rax], '1'
    jne     .right_next
    inc     r9d
.right_next:
    dec     eax
    jmp     .right

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
