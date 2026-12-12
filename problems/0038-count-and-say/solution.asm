; LeetCode 38. Count and Say
; char *countAndSay(int n)
;
; 从 "1" 开始做 n-1 轮外观数列：每轮扫描当前串，统计连续相同字符的个数，
; 把「个数数字 + 字符」追加到另一个缓冲区，然后交换两个缓冲区。
; n <= 30，最长串 4462 字节，两个 4608 字节的 .bss 缓冲足够。
;
; System V AMD64 ABI: edi = n

default rel

%define CSN 4608

section .bss
cs_a: resb CSN
cs_b: resb CSN

section .text

global countAndSay
countAndSay:
    push    rbx
    push    r12
    push    r13
    push    r14

    lea     r12, [rel cs_a]
    lea     r13, [rel cs_b]
    mov     byte [r12], '1'
    mov     byte [r12 + 1], 0
    mov     r14d, 2                 ; 轮次
.round:
    cmp     r14d, edi
    jg      .done

    xor     r8d, r8d                ; 读下标
    xor     r9d, r9d                ; 写下标
.enc:
    movzx   eax, byte [r12 + r8]
    test    al, al
    jz      .enc_done
    mov     ecx, 1
.cnt:
    movzx   edx, byte [r12 + r8 + 1]
    cmp     edx, eax
    jne     .flush
    inc     ecx
    inc     r8d
    jmp     .cnt
.flush:
    mov     edx, ecx
    add     edx, '0'
    mov     byte [r13 + r9], dl
    inc     r9d
    mov     byte [r13 + r9], al
    inc     r9d
    inc     r8d
    jmp     .enc
.enc_done:
    movsxd  rdx, r9d
    mov     byte [r13 + rdx], 0

    mov     rax, r12                ; 交换读写缓冲
    mov     r12, r13
    mov     r13, rax
    inc     r14d
    jmp     .round
.done:
    mov     rax, r12
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
