; LeetCode 2269. Find the K-Beauty of a Number
; int divisorSubstrings(int num, int k)
; 把 num 转成十进制字符串，滑动长度为 k 的窗口，将窗口解释为整数，
; 若该整数非零且能整除 num，则计数加一。
;
; System V AMD64 ABI: edi = num, esi = k

default rel

section .text
global divisorSubstrings
divisorSubstrings:
    sub     rsp, 32
    mov     eax, edi
    xor     ecx, ecx
    mov     r8d, 10
.extract:
    xor     edx, edx
    div     r8d
    add     edx, '0'
    mov     byte [rsp + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .extract

    xor     eax, eax                ; 反转成高位在前的字符串
    lea     edx, [rcx - 1]
.reverse:
    cmp     eax, edx
    jge     .ready
    mov     r8b, byte [rsp + rax]
    mov     r9b, byte [rsp + rdx]
    mov     byte [rsp + rax], r9b
    mov     byte [rsp + rdx], r8b
    inc     eax
    dec     edx
    jmp     .reverse

.ready:
    mov     r11d, edi               ; num
    mov     r10d, esi               ; k
    xor     edi, edi                ; 计数
    xor     r9d, r9d                ; 窗口起点
.window:
    lea     eax, [r9 + r10]         ; 窗口结束位置
    cmp     eax, ecx
    jg      .done
    mov     esi, r9d                ; 窗口内下标
    xor     r8d, r8d                ; 窗口数值
.digit:
    cmp     esi, eax
    jge     .check
    imul    r8d, r8d, 10
    movzx   edx, byte [rsp + rsi]
    sub     edx, '0'
    add     r8d, edx
    inc     esi
    jmp     .digit
.check:
    test    r8d, r8d                ; 0 不能作除数
    jz      .next
    mov     eax, r11d
    xor     edx, edx
    div     r8d
    test    edx, edx
    jnz     .next
    inc     edi
.next:
    inc     r9d
    jmp     .window

.done:
    mov     eax, edi
    add     rsp, 32
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
