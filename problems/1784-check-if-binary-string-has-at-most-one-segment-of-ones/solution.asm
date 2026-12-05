; LeetCode 1784. Check if Binary String Has at Most One Segment of Ones
; bool checkOnesSegment(char *s)
; 统计连续 1 的段数（0 -> 1 的跳变次数），判断是否不超过 1。
;
; System V AMD64 ABI: rdi = s, 返回值 eax = 0/1

default rel

section .text
global checkOnesSegment
checkOnesSegment:
    xor     eax, eax                ; 段数
    xor     edx, edx                ; 当前是否处于 1 的段中

.loop:
    mov     cl, byte [rdi]
    test    cl, cl
    jz      .done
    cmp     cl, '1'
    jne     .zero

    test    edx, edx
    jnz     .next
    inc     eax                     ; 从 0 进入新的 1 段
    mov     edx, 1
    jmp     .next

.zero:
    xor     edx, edx

.next:
    inc     rdi
    jmp     .loop

.done:
    cmp     eax, 1
    setle   al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
