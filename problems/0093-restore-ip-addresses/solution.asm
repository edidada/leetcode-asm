; LeetCode 93. Restore IP Addresses
; char **restoreIpAddresses(char *s, int *returnSize)
;
; 三重循环枚举前三段的长度 a/b/c（各 1..3），第四段长度由总长推出，
; 逐段校验「无多余前导零」「值 <= 255」，全部合法才写入结果区。

default rel

section .bss
align 8
s93_arena: resb 64 * 24
s93_out:   resq 64

section .text

global restoreIpAddresses
restoreIpAddresses:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     r12, rdi                 ; s
    mov     r13, rsi                 ; returnSize

    xor     ecx, ecx
.sl:
    cmp     byte [r12 + rcx], 0
    je      .sld
    inc     ecx
    jmp     .sl
.sld:
    mov     r14d, ecx                ; n
    xor     r15d, r15d               ; cnt

    mov     ebx, 1
.la:
    cmp     ebx, 3
    jg      .done
    mov     ebp, 1
.lb:
    cmp     ebp, 3
    jg      .na
    mov     dword [rsp + 16], 1
.lc:
    cmp     dword [rsp + 16], 3
    jg      .nb
    mov     eax, r14d
    sub     eax, ebx
    sub     eax, ebp
    sub     eax, [rsp + 16]
    cmp     eax, 1                   ; d 至少 1 位
    jl      .nc
    cmp     eax, 3                   ; d 至多 3 位
    jg      .nc

    mov     [rsp + 0], ebx
    mov     [rsp + 4], ebp
    mov     ecx, [rsp + 16]
    mov     [rsp + 8], ecx
    mov     [rsp + 12], eax

    mov     eax, r15d
    imul    eax, eax, 24
    lea     rcx, [s93_arena]
    movsxd  rax, eax
    add     rcx, rax
    mov     [rsp + 24], rcx          ; 本条的字符串缓冲
    mov     dword [rsp + 32], 0      ; 已消费的输入位置 pos
    mov     dword [rsp + 40], 0      ; 已写入的长度 off
    mov     dword [rsp + 48], 0      ; 段号 i
.seg:
    mov     ecx, [rsp + 48]
    cmp     ecx, 4
    jge     .emit
    movsxd  rcx, ecx
    mov     esi, [rsp + rcx * 4]     ; len
    cmp     esi, 1
    jle     .val
    mov     edx, [rsp + 32]
    movsxd  rdx, edx
    cmp     byte [r12 + rdx], 48     ; 多位数不能以 '0' 开头
    je      .nc
.val:
    xor     edi, edi
    xor     r8d, r8d
.vl:
    cmp     r8d, esi
    jge     .vd
    imul    edi, edi, 10
    mov     edx, [rsp + 32]
    add     edx, r8d
    movsxd  rdx, edx
    movzx   eax, byte [r12 + rdx]
    sub     eax, 48
    add     edi, eax
    inc     r8d
    jmp     .vl
.vd:
    cmp     edi, 255
    jg      .nc
    xor     r8d, r8d
.cl:
    cmp     r8d, esi
    jge     .cd
    mov     edx, [rsp + 32]
    add     edx, r8d
    movsxd  rdx, edx
    movzx   eax, byte [r12 + rdx]
    mov     edx, [rsp + 40]
    add     edx, r8d
    mov     rdi, [rsp + 24]
    movsxd  rdx, edx
    mov     [rdi + rdx], al
    inc     r8d
    jmp     .cl
.cd:
    mov     edx, [rsp + 32]
    add     edx, esi
    mov     [rsp + 32], edx
    mov     edx, [rsp + 40]
    add     edx, esi
    cmp     dword [rsp + 48], 3
    jge     .nodot
    mov     rdi, [rsp + 24]
    movsxd  rdx, edx
    mov     byte [rdi + rdx], 46
    inc     edx
.nodot:
    mov     [rsp + 40], edx
    inc     dword [rsp + 48]
    jmp     .seg
.emit:
    mov     ecx, [rsp + 40]
    mov     rdi, [rsp + 24]
    movsxd  rcx, ecx
    mov     byte [rdi + rcx], 0
    mov     eax, r15d
    lea     rdx, [s93_out]
    mov     [rdx + rax * 8], rdi
    inc     r15d
.nc:
    inc     dword [rsp + 16]
    jmp     .lc
.nb:
    inc     ebp
    jmp     .lb
.na:
    inc     ebx
    jmp     .la
.done:
    mov     eax, r15d
    mov     [r13], eax
    lea     rax, [s93_out]
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
