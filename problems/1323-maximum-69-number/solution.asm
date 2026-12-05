; LeetCode 1323. Maximum 69 Number
; int maximum69Number(int num)
; 把最高位的 6 改成 9 即可得到最大值；若没有 6，直接返回原数。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global maximum69Number
maximum69Number:
    sub     rsp, 16
    mov     eax, edi
    xor     ecx, ecx                ; 位数
.digits:
    xor     edx, edx
    mov     r8d, 10
    div     r8d
    mov     byte [rsp + rcx], dl    ; 最低位存在下标 0
    inc     ecx
    test    eax, eax
    jnz     .digits

    mov     r11d, ecx               ; 位数
    xor     ecx, ecx                ; 从低位开始扫描
    mov     r9d, 1                  ; place = 10^i
    xor     r10d, r10d              ; 需要增加的值
.scan:
    cmp     ecx, r11d
    jge     .apply
    movzx   eax, byte [rsp + rcx]
    cmp     eax, 6
    jne     .next
    lea     r10d, [r9 + r9*2]       ; 3 * place
.next:
    imul    r9d, r9d, 10
    inc     ecx
    jmp     .scan

.apply:
    mov     eax, edi
    add     eax, r10d               ; 最后一次记录的是最高位的 6
    add     rsp, 16
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
