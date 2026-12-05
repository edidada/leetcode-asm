; LeetCode 2864. Maximum Odd Binary Number
; char *maximumOddBinaryNumber(char *s)
; 奇数的最低位必须是 1。把除一个 1 以外的所有 1 放在最前面，接着放所有 0，
; 最后放一个 1，即可得到最大的奇数二进制串。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = 静态缓冲区指针

default rel

section .bss
align 1
max_odd_binary_buffer:
    resb 512

section .text
global maximumOddBinaryNumber
maximumOddBinaryNumber:
    lea     r8, [rel max_odd_binary_buffer]
    xor     ecx, ecx                ; ones
    xor     edx, edx                ; length
.count:
    movzx   eax, byte [rdi + rdx]
    test    al, al
    jz      .counted
    cmp     al, '1'
    jne     .count_next
    inc     ecx
.count_next:
    inc     edx
    jmp     .count

.counted:
    sub     edx, ecx                ; edx = zeros
    lea     r9d, [rcx - 1]          ; 保留一个 1 放末尾
    xor     eax, eax                ; 写指针

.write_ones:
    cmp     eax, r9d
    jge     .write_zeros
    mov     byte [r8 + rax], '1'
    inc     eax
    jmp     .write_ones

.write_zeros:
    test    edx, edx
    jz      .write_last
    mov     byte [r8 + rax], '0'
    inc     eax
    dec     edx
    jmp     .write_zeros

.write_last:
    mov     byte [r8 + rax], '1'
    inc     eax
    mov     byte [r8 + rax], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
