; LeetCode 1646. Get Maximum in Generated Array
; int getMaximumGenerated(int n)
; 按规则生成 nums[0..n]：偶数下标取 nums[i/2]，奇数下标取
; nums[i/2] + nums[i/2+1]，同时维护最大值。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

section .bss
align 4
gen_nums:
    resd 128

section .text
global getMaximumGenerated
getMaximumGenerated:
    lea     r8, [rel gen_nums]
    mov     dword [r8], 0
    test    edi, edi
    jz      .zero
    mov     dword [r8 + 4], 1
    mov     eax, 1                  ; max
    mov     ecx, 2                  ; i
.loop:
    cmp     ecx, edi
    jg      .done
    mov     edx, ecx
    shr     edx, 1
    test    ecx, 1
    jnz     .odd
    mov     r9d, dword [r8 + rdx*4]
    mov     dword [r8 + rcx*4], r9d
    jmp     .update
.odd:
    mov     r9d, dword [r8 + rdx*4]
    add     r9d, dword [r8 + rdx*4 + 4]
    mov     dword [r8 + rcx*4], r9d
.update:
    cmp     r9d, eax
    jle     .next
    mov     eax, r9d
.next:
    inc     ecx
    jmp     .loop
.done:
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
