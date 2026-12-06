; LeetCode 1864. Minimum Number of Swaps to Make the Binary String Alternating
; int minSwaps(char *s)
; 统计 0/1 数量。若数量差超过 1 则不可能。分别计算两种交替模式下的
; 错位数，交换次数为错位数的一半；数量相等时取较小值，否则只能采用
; 数量较多字符开头的模式。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global minSwaps
minSwaps:
    xor     r8d, r8d                ; 长度
    xor     r9d, r9d                ; 0 的个数
    xor     r10d, r10d              ; 以 0 开头的模式下的错位数

.loop:
    mov     al, byte [rdi + r8]
    test    al, al
    jz      .done
    cmp     al, '0'
    jne     .not_zero
    inc     r9d
.not_zero:
    test    r8d, 1
    jnz     .odd
    cmp     al, '0'                 ; 偶数位期望 0
    je      .next
    inc     r10d
    jmp     .next
.odd:
    cmp     al, '1'                 ; 奇数位期望 1
    je      .next
    inc     r10d
.next:
    inc     r8d
    jmp     .loop

.done:
    mov     eax, r8d
    sub     eax, r9d                ; 1 的个数
    mov     ecx, r9d
    sub     ecx, eax                ; zeros - ones
    cmp     ecx, 1
    jg      .impossible
    cmp     ecx, -1
    jl      .impossible

    mov     edx, r8d
    sub     edx, r10d               ; 以 1 开头的模式下的错位数
    test    ecx, ecx
    jz      .equal
    jg      .start_zero
    mov     eax, edx                ; 1 更多，必须 1 开头
    shr     eax, 1
    ret
.start_zero:
    mov     eax, r10d
    shr     eax, 1
    ret
.equal:
    cmp     r10d, edx
    jle     .use_zero
    mov     eax, edx
    shr     eax, 1
    ret
.use_zero:
    mov     eax, r10d
    shr     eax, 1
    ret

.impossible:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
