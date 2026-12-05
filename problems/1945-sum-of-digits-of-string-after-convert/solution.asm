; LeetCode 1945. Sum of Digits of String After Convert
; int getLucky(char *s, int k)
; 先把每个字母映射为 1..26 并累加其十进制数位和（即第一次转换），
; 再对其结果重复做 k-1 次数位和。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

default rel

section .text
global getLucky
getLucky:
    mov     r8, rdi                 ; s
    xor     r9d, r9d                ; 数位和

.convert:
    movzx   eax, byte [r8]
    test    al, al
    jz      .ready
    sub     eax, 'a'
    inc     eax                     ; 字母值 1..26
    xor     edx, edx
    mov     ecx, 10
    div     ecx                     ; eax = v/10, edx = v%10
    add     r9d, eax
    add     r9d, edx
    inc     r8
    jmp     .convert

.ready:
    dec     esi                     ; 第一次转换已计入
    jz      .done

.sums:
    mov     eax, r9d
    xor     r9d, r9d
.digit:
    xor     edx, edx
    mov     ecx, 10
    div     ecx
    add     r9d, edx
    test    eax, eax
    jnz     .digit
    dec     esi
    jnz     .sums

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
