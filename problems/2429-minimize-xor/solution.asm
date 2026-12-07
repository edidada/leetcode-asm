; LeetCode 2429. Minimize XOR
; int minimizeXor(int num1, int num2)
; 先统计 num2 的置位数，再优先在 num1 已有的高位上放 1，剩余位从低位补足。
;
; System V AMD64 ABI: edi = num1, esi = num2, 返回值 eax

default rel

section .text
global minimizeXor
minimizeXor:
    ; 统计 num2 的 popcount
    mov     eax, esi
    xor     ecx, ecx
.popcount:
    test    eax, eax
    jz      .got_count
    mov     edx, eax
    and     edx, 1
    add     ecx, edx
    shr     eax, 1
    jmp     .popcount
.got_count:
    xor     eax, eax                ; 结果
    mov     r8d, ecx                ; 还需要放置的 1 的数量

    ; 第一轮：复用 num1 的高位
    mov     ecx, 30
.reuse:
    test    r8d, r8d
    jz      .ret
    test    ecx, ecx
    js      .fill
    bt      edi, ecx
    jnc     .reuse_next
    bts     eax, ecx
    dec     r8d
.reuse_next:
    dec     ecx
    jmp     .reuse

    ; 第二轮：从低位补足未使用的 1
.fill:
    xor     ecx, ecx
.fill_loop:
    test    r8d, r8d
    jz      .ret
    cmp     ecx, 31
    jg      .ret
    bt      eax, ecx
    jc      .fill_next
    bts     eax, ecx
    dec     r8d
.fill_next:
    inc     ecx
    jmp     .fill_loop

.ret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
