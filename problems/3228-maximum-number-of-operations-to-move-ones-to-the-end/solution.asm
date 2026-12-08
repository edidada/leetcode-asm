; LeetCode 3228. Maximum Number of Operations to Move Ones to the End
; int maxOperations(char *s)
; 每个连续的 0 段结束（下一个字符是 1 或字符串结束）时，
; 此前出现过的每个 1 都可以依次跨过这一整段 0，贡献“此前 1 的个数”次操作。

default rel

section .text
global maxOperations
maxOperations:
    xor     eax, eax                ; 已见到的 1 的数量
    xor     edx, edx                ; 操作总数
    xor     ecx, ecx                ; 下标
.loop:
    movzx   r8d, byte [rdi + rcx]
    test    r8b, r8b
    jz      .done
    cmp     r8b, '1'
    jne     .zero
    inc     eax
    jmp     .next
.zero:
    movzx   r9d, byte [rdi + rcx + 1]
    test    r9b, r9b
    jz      .add_run
    cmp     r9b, '1'
    jne     .next
.add_run:
    add     edx, eax
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
