; LeetCode 1963. Minimum Number of Swaps to Make the String Balanced
; int minSwapsBalanced(char *s)
; 扫描字符串，统计未配对的右括号造成的最大深度 maxDiff，
; 每交换一对括号可以消除两层不平衡，答案为 (maxDiff + 1) / 2。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global minSwapsBalanced
minSwapsBalanced:
    xor     r8d, r8d                ; 已见 '[' 数
    xor     r9d, r9d                ; 已见 ']' 数
    xor     r10d, r10d              ; 最大不平衡深度
    xor     ecx, ecx
.loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .done
    cmp     al, '['
    je      .open
    inc     r9d                     ; ']'
    jmp     .check
.open:
    inc     r8d
.check:
    mov     eax, r9d
    sub     eax, r8d
    cmp     eax, r10d
    jle     .next
    mov     r10d, eax
.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r10d
    inc     eax
    shr     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
