; LeetCode 2288. Apply Discount to Prices
; char *discountPrices(char *sentence, int discount)
; 按空格切分单词。若单词形如 '$' + 若干数字，则它是一个价格：
;   折后价（美元） = value * (100 - discount) / 100
; 由于 value 和百分比都是整数，可以直接用「美分」计算：
;   cents = value * (100 - discount)
; 然后输出 dollars.cents，固定两位小数。
; 其他单词原样复制。结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = sentence, esi = discount, 返回值 rax

default rel

section .bss
discount_output:
    resb 1000000
discount_digits:
    resb 24

section .text
global discountPrices
discountPrices:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                    ; sentence
    mov     r15d, esi                   ; discount

    xor     r14d, r14d
.len:
    cmp     byte [rbx + r14], 0
    je      .len_done
    inc     r14d
    jmp     .len

.len_done:
    lea     r12, [rel discount_output]
    xor     r13d, r13d                  ; i = 0

.word_loop:
    cmp     r13d, r14d
    jge     .finish

    mov     ecx, r13d
.find_end:
    cmp     ecx, r14d
    jge     .end_found
    cmp     byte [rbx + rcx], ' '
    je      .end_found
    inc     ecx
    jmp     .find_end

.end_found:
    mov     ebp, ecx                    ; j = 单词结束位置

    ; 价格必须以 '$' 开头，且后面至少有一位数字
    cmp     byte [rbx + r13], '$'
    jne     .copy_word
    lea     eax, [r13 + 1]
    cmp     ebp, eax
    jle     .copy_word

    mov     ecx, eax
.check_digits:
    cmp     ecx, ebp
    jge     .price
    mov     al, byte [rbx + rcx]
    cmp     al, '0'
    jb      .copy_word
    cmp     al, '9'
    ja      .copy_word
    inc     ecx
    jmp     .check_digits

.price:
    xor     eax, eax
    lea     ecx, [r13 + 1]
.parse:
    cmp     ecx, ebp
    jge     .parsed
    imul    rax, rax, 10
    movzx   edx, byte [rbx + rcx]
    sub     edx, '0'
    add     rax, rdx
    inc     ecx
    jmp     .parse

.parsed:
    mov     r9d, 100
    sub     r9d, r15d                   ; 100 - discount
    imul    rax, r9                     ; cents

    xor     edx, edx
    mov     r10, 100
    div     r10                         ; rax = dollars, rdx = cents 余数
    mov     r11, rdx                    ; 保存两位小数部分

    mov     byte [r12], '$'
    inc     r12

    lea     r8, [rel discount_digits]
    xor     ecx, ecx
    test    rax, rax
    jnz     .div_loop
    mov     byte [r8], '0'
    mov     ecx, 1
    jmp     .emit_dollars

.div_loop:
    test    rax, rax
    jz      .emit_dollars
    xor     edx, edx
    mov     r10, 10
    div     r10
    add     dl, '0'
    mov     byte [r8 + rcx], dl
    inc     ecx
    jmp     .div_loop

.emit_dollars:
    mov     edx, ecx
    dec     edx
.emit_digit:
    test    edx, edx
    js      .after_dollars
    mov     al, byte [r8 + rdx]
    mov     byte [r12], al
    inc     r12
    dec     edx
    jmp     .emit_digit

.after_dollars:
    mov     byte [r12], '.'
    inc     r12

    mov     rax, r11
    xor     edx, edx
    mov     r10, 10
    div     r10                         ; rax = 十位, rdx = 个位
    add     al, '0'
    mov     byte [r12], al
    inc     r12
    add     dl, '0'
    mov     byte [r12], dl
    inc     r12
    jmp     .next_word

.copy_word:
    mov     edx, r13d
.copy_loop:
    cmp     edx, ebp
    jge     .next_word
    mov     al, byte [rbx + rdx]
    mov     byte [r12], al
    inc     r12
    inc     edx
    jmp     .copy_loop

.next_word:
    cmp     ebp, r14d
    jge     .finish
    mov     byte [r12], ' '
    inc     r12
    lea     r13d, [rbp + 1]
    jmp     .word_loop

.finish:
    mov     byte [r12], 0
    lea     rax, [rel discount_output]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
