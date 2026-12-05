; LeetCode 657. Robot Return to Origin
; bool judgeCircle(char *moves)
; 统计水平、垂直方向的位移，最终都为 0 则回到原点。
;
; System V AMD64 ABI: rdi = moves, 返回值 al

default rel

section .text
global judgeCircle
judgeCircle:
    xor     ecx, ecx                ; x
    xor     edx, edx                ; y

.loop:
    mov     al, byte [rdi]
    test    al, al
    jz      .check
    cmp     al, 'U'
    je      .up
    cmp     al, 'D'
    je      .down
    cmp     al, 'L'
    je      .left
    cmp     al, 'R'
    je      .right
    jmp     .next

.up:
    inc     edx
    jmp     .next
.down:
    dec     edx
    jmp     .next
.left:
    dec     ecx
    jmp     .next
.right:
    inc     ecx

.next:
    inc     rdi
    jmp     .loop

.check:
    test    ecx, ecx
    jne     .false
    test    edx, edx
    sete    al
    movzx   eax, al
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
