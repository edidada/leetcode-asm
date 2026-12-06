; LeetCode 3692. Majority Frequency Characters
; char *majorityFrequencyGroup(char *s)
; 统计每个字母的频率后按频率分组，取“字母个数最多”的频率组；数量并列时取频率更大的一组。
;
; System V AMD64 ABI

default rel

section .bss
align 8
mf_cnt:
    resd 26
mf_grp:
    resd 110
mf_out:
    resb 32

section .text
global majorityFrequencyGroup
majorityFrequencyGroup:
    lea     r8, [rel mf_cnt]
    lea     r11, [rel mf_grp]
    xor     ecx, ecx
.zero:
    cmp     ecx, 26
    jge     .zero_grp
    mov     dword [r8 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.zero_grp:
    xor     ecx, ecx
.zg:
    cmp     ecx, 110
    jge     .count
    mov     dword [r11 + rcx * 4], 0
    inc     ecx
    jmp     .zg
.count:
    xor     ecx, ecx
.cnt:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .group
    sub     eax, 97
    inc     dword [r8 + rax * 4]
    inc     ecx
    jmp     .cnt
.group:
    xor     ecx, ecx
.grp:
    cmp     ecx, 26
    jge     .pick
    mov     eax, dword [r8 + rcx * 4]
    test    eax, eax
    jz      .grp_next
    inc     dword [r11 + rax * 4]
.grp_next:
    inc     ecx
    jmp     .grp
.pick:
    mov     r9d, 1
    xor     r10d, r10d
    mov     ecx, 1
.pk:
    cmp     ecx, 110
    jge     .emit_setup
    mov     eax, dword [r11 + rcx * 4]
    cmp     eax, r10d
    jl      .pk_next
    jg      .pk_new
    mov     r9d, ecx
    jmp     .pk_next
.pk_new:
    mov     r9d, ecx
    mov     r10d, eax
.pk_next:
    inc     ecx
    jmp     .pk
.emit_setup:
    lea     r11, [rel mf_out]
    xor     ecx, ecx
    xor     edx, edx
.emit:
    cmp     ecx, 26
    jge     .done
    mov     eax, dword [r8 + rcx * 4]
    cmp     eax, r9d
    jne     .emit_next
    mov     eax, ecx
    add     eax, 97
    mov     byte [r11 + rdx], al
    inc     edx
.emit_next:
    inc     ecx
    jmp     .emit
.done:
    mov     byte [r11 + rdx], 0
    mov     rax, r11
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
