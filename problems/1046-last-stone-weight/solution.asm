; LeetCode 1046. Last Stone Weight
; int lastStoneWeight(int *stones, int stonesSize)
; 石头的重量不超过 1000，用计数数组每轮取两个最大重量相减后放回。
;
; System V AMD64 ABI

default rel

section .bss
align 4
ls_cnt:
    resd 1001

section .text
global lastStoneWeight
lastStoneWeight:
    push    rbx
    push    r12
    sub     rsp, 8
    lea     rbx, [rel ls_cnt]
    xor     ecx, ecx
.clr:
    mov     dword [rbx + rcx * 4], 0
    inc     ecx
    cmp     ecx, 1001
    jl      .clr
    xor     ecx, ecx
.cnt:
    cmp     ecx, esi
    jge     .cnt_done
    mov     eax, dword [rdi + rcx * 4]
    inc     dword [rbx + rax * 4]
    inc     ecx
    jmp     .cnt
.cnt_done:
    mov     r12d, esi
.while:
    cmp     r12d, 1
    jle     .fin
    mov     rdi, rbx
    call    stone_take_max
    mov     r8d, eax
    mov     rdi, rbx
    call    stone_take_max
    sub     r12d, 2
    cmp     r8d, eax
    je      .while
    mov     edx, r8d
    sub     edx, eax
    mov     ecx, edx
    sar     ecx, 31
    xor     edx, ecx
    sub     edx, ecx
    inc     dword [rbx + rdx * 4]
    inc     r12d
    jmp     .while
.fin:
    cmp     r12d, 1
    jne     .zero
    mov     ecx, 1000
.find:
    cmp     dword [rbx + rcx * 4], 0
    jne     .got
    dec     ecx
    jmp     .find
.got:
    mov     eax, ecx
    jmp     .out
.zero:
    xor     eax, eax
.out:
    add     rsp, 8
    pop     r12
    pop     rbx
    ret

stone_take_max:
    mov     ecx, 1000
.scan:
    cmp     dword [rdi + rcx * 4], 0
    jne     .hit
    dec     ecx
    jmp     .scan
.hit:
    dec     dword [rdi + rcx * 4]
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
