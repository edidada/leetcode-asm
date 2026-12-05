; LeetCode 2243. Calculate Digit Sum of a String
; char *digitSum(char *s, int k)
; 反复把字符串按每 k 个字符分组，对每组数字求和并把各组的和按顺序
; 拼接成新字符串，直到长度不超过 k。使用两个静态缓冲区轮换。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 rax

default rel

section .bss
digit_sum_buffer_a:
    resb 256
digit_sum_buffer_b:
    resb 256

section .text
global digitSum
digitSum:
    push    rbx
    push    r12
    push    r13
    push    r15
    sub     rsp, 64                 ; 十进制数字临时区

    mov     r15d, esi               ; k
    lea     r8, [rel digit_sum_buffer_a]  ; 当前字符串
    lea     r9, [rel digit_sum_buffer_b]  ; 下一轮字符串

    xor     ecx, ecx                ; 复制输入
.copy:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .copied
    mov     byte [r8 + rcx], al
    inc     ecx
    jmp     .copy
.copied:
    mov     byte [r8 + rcx], 0
    mov     r12d, ecx               ; 当前长度
    mov     esi, 10                 ; 除法常量

.loop:
    cmp     r12d, r15d
    jle     .finish
    xor     r13d, r13d              ; 新字符串长度
    xor     ebx, ebx                ; 输入下标

.group:
    cmp     ebx, r12d
    jge     .group_done
    lea     eax, [rbx + r15]        ; 组结束位置 = min(i + k, len)
    cmp     eax, r12d
    jle     .have_end
    mov     eax, r12d
.have_end:
    mov     r10d, eax
    xor     ecx, ecx                ; 组内数字和
.sum_loop:
    cmp     ebx, r10d
    jge     .emit
    movzx   eax, byte [r8 + rbx]
    sub     eax, '0'
    add     ecx, eax
    inc     ebx
    jmp     .sum_loop

.emit:
    mov     eax, ecx                ; 和的十进制各位
    xor     r11d, r11d
    test    eax, eax
    jnz     .convert
    mov     byte [rsp], '0'
    mov     r11d, 1
    jmp     .write_rev
.convert:
    xor     edx, edx
    div     esi
    add     edx, '0'
    mov     byte [rsp + r11], dl
    inc     r11d
    test    eax, eax
    jnz     .convert
.write_rev:
    dec     r11d                    ; 从最高位写回字符串
.write_loop:
    mov     al, byte [rsp + r11]
    mov     byte [r9 + r13], al
    inc     r13d
    dec     r11d
    jns     .write_loop
    jmp     .group

.group_done:
    mov     r12d, r13d
    xchg    r8, r9                  ; 交换两个缓冲区
    jmp     .loop

.finish:
    mov     byte [r8 + r12], 0
    mov     rax, r8
    add     rsp, 64
    pop     r15
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
