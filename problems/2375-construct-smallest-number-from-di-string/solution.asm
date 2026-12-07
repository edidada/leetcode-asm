; LeetCode 2375. Construct Smallest Number From DI String
; char *smallestNumber(char *pattern)
; 贪心 + 栈：依次把数字 1..n+1 压栈，遇到 'I' 或字符串结束时
; 把栈内数字全部弹出写入结果。这样每段连续的 'D' 会逆序输出，
; 得到满足条件的字典序最小排列。
;
; System V AMD64 ABI: rdi = pattern, 返回值 rax = 静态缓冲区

default rel

section .bss
sn_buf:
    resb 16
sn_stack:
    resd 16

section .text
global smallestNumber
smallestNumber:
    lea     r8, [rel sn_buf]        ; output pointer
    lea     r9, [rel sn_stack]      ; stack base
    xor     r10d, r10d              ; stack pointer
    xor     ecx, ecx                ; next digit index
.outer:
    lea     eax, [rcx + 1]          ; digit = index + 1
    mov     [r9 + r10*4], eax
    inc     r10d
    mov     al, [rdi + rcx]
    test    al, al                  ; end of pattern
    jz      .flush
    cmp     al, 'I'
    jne     .next
.flush:
.pop:
    test    r10d, r10d
    jz      .popped
    dec     r10d
    mov     eax, [r9 + r10*4]
    add     al, '0'
    mov     [r8], al
    inc     r8
    jmp     .pop
.popped:
    cmp     byte [rdi + rcx], 0
    je      .done
.next:
    inc     ecx
    jmp     .outer
.done:
    mov     byte [r8], 0
    lea     rax, [rel sn_buf]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
