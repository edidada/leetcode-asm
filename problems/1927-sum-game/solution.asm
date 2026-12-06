; LeetCode 1927. Sum Game
; bool sumGame(char *num)
; 统计左右两半的数字和 sL/sR 与问号数 qL/qR：
;   - 问号总数为奇数时 Alice 走最后一步，必胜；
;   - 否则 Bob 只有在 2*(sL-sR) == 9*(qR-qL) 时才能保证和相等。
; 返回 true 表示 Alice 获胜。
;
; System V AMD64 ABI: rdi = num, 返回值 al

default rel

section .text
global sumGame
sumGame:
    ; 求字符串长度
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    mov     edx, ecx                ; 总长度
    mov     r8d, ecx
    shr     r8d, 1                  ; 半长

    xor     r9d, r9d                ; sL
    xor     r10d, r10d              ; qL
    xor     ecx, ecx
.left:
    cmp     ecx, r8d
    jge     .right_init
    movzx   eax, byte [rdi + rcx]
    cmp     al, '?'
    je      .left_q
    sub     eax, '0'
    add     r9d, eax
    jmp     .left_next
.left_q:
    inc     r10d
.left_next:
    inc     ecx
    jmp     .left

.right_init:
    xor     r11d, r11d              ; sR
    xor     esi, esi                ; qR
.right:
    cmp     ecx, edx
    jge     .judge
    movzx   eax, byte [rdi + rcx]
    cmp     al, '?'
    je      .right_q
    sub     eax, '0'
    add     r11d, eax
    jmp     .right_next
.right_q:
    inc     esi
.right_next:
    inc     ecx
    jmp     .right

.judge:
    ; 问号总数为奇数 -> Alice 胜
    mov     eax, r10d
    add     eax, esi
    test    eax, 1
    jnz     .alice

    ; 2*(sL - sR) != 9*(qR - qL) -> Alice 胜
    mov     eax, r9d
    sub     eax, r11d
    shl     eax, 1
    mov     ecx, esi
    sub     ecx, r10d
    imul    ecx, ecx, 9
    cmp     eax, ecx
    setne   al
    movzx   eax, al
    ret

.alice:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
