; LeetCode 3950. Exactly One Consecutive Set Bits Pair
; bool consecutiveSetBits(int n)
; 逐位检查 (n >> i) & 3 是否等于 3，统计出相邻同时为 1 的对数，等于 1 才为真。
;
; System V AMD64 ABI: edi = n

default rel

section .text
global consecutiveSetBits
consecutiveSetBits:
    mov     eax, edi
    xor     r8d, r8d                ; 对数
    xor     ecx, ecx                ; 位移
.loop:
    test    eax, eax
    jz      .done
    mov     edx, edi
    shr     edx, cl
    and     edx, 3
    cmp     edx, 3
    jne     .next
    inc     r8d
.next:
    inc     ecx
    shr     eax, 1
    jmp     .loop
.done:
    xor     eax, eax
    cmp     r8d, 1
    sete    al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits