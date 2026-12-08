; LeetCode 3280. Convert Date to Binary
; char *convertDateToBinary(char *date)
; 解析 YYYY-MM-DD，把年、月、日分别转成二进制（无前导零），用 '-' 连接。
;
; System V AMD64 ABI: rdi = date, 返回值 rax

default rel

section .bss
align 8
dt_out: resb 128

section .text
global convertDateToBinary
convertDateToBinary:
    mov     rsi, rdi                ; date
    lea     rdi, [rel dt_out]

    ; year
    movzx   eax, byte [rsi]
    sub     eax, 48
    imul    eax, eax, 1000
    movzx   ecx, byte [rsi + 1]
    sub     ecx, 48
    imul    ecx, ecx, 100
    add     eax, ecx
    movzx   ecx, byte [rsi + 2]
    sub     ecx, 48
    imul    ecx, ecx, 10
    add     eax, ecx
    movzx   ecx, byte [rsi + 3]
    sub     ecx, 48
    add     eax, ecx
    call    .emit
    mov     byte [rdi], '-'
    inc     rdi

    ; month
    movzx   eax, byte [rsi + 5]
    sub     eax, 48
    imul    eax, eax, 10
    movzx   ecx, byte [rsi + 6]
    sub     ecx, 48
    add     eax, ecx
    call    .emit
    mov     byte [rdi], '-'
    inc     rdi

    ; day
    movzx   eax, byte [rsi + 8]
    sub     eax, 48
    imul    eax, eax, 10
    movzx   ecx, byte [rsi + 9]
    sub     ecx, 48
    add     eax, ecx
    call    .emit

    mov     byte [rdi], 0
    lea     rax, [rel dt_out]
    ret

; eax = 数值，rdi = 输出位置；写完后 rdi 前移
.emit:
    sub     rsp, 40
    xor     ecx, ecx
    test    eax, eax
    jnz     .bits
    mov     byte [rsp], 48
    mov     ecx, 1
    jmp     .write
.bits:
    mov     r8d, eax
.bloop:
    test    r8d, r8d
    jz      .write
    mov     edx, r8d
    and     edx, 1
    add     edx, 48
    mov     byte [rsp + rcx], dl
    inc     ecx
    shr     r8d, 1
    jmp     .bloop
.write:
    mov     edx, ecx
.rev:
    dec     edx
    js      .end
    mov     al, byte [rsp + rdx]
    mov     byte [rdi], al
    inc     rdi
    jmp     .rev
.end:
    add     rsp, 40
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
