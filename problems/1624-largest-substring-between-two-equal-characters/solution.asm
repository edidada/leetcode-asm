; LeetCode 1624. Largest Substring Between Two Equal Characters
; int maxLengthBetweenEqualCharacters(char *s)
; 记录 26 个小写字母首次出现的位置，再次遇到时计算中间子串长度并取最大。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global maxLengthBetweenEqualCharacters
maxLengthBetweenEqualCharacters:
    sub     rsp, 104                ; 26 个 int 的首位置表
    mov     r8, rsp
    mov     eax, -1
    xor     ecx, ecx

.init:
    cmp     ecx, 26
    jge     .scan
    mov     dword [r8 + rcx*4], -1
    inc     ecx
    jmp     .init

.scan:
    xor     ecx, ecx                ; current index
    mov     edx, -1                 ; best length

.scan_loop:
    movzx   r9d, byte [rdi + rcx]
    test    r9d, r9d
    jz      .done
    sub     r9d, 'a'
    mov     r10d, dword [r8 + r9*4]
    cmp     r10d, -1
    jne     .seen
    mov     dword [r8 + r9*4], ecx
    jmp     .next

.seen:
    mov     r11d, ecx
    sub     r11d, r10d
    dec     r11d                    ; length between equal chars
    cmp     r11d, edx
    cmovg   edx, r11d

.next:
    inc     ecx
    jmp     .scan_loop

.done:
    mov     eax, edx
    add     rsp, 104
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
