; LeetCode 3618. Split Array by Prime Indices
; long long splitArray(int *nums, int numsSize)
; 下标为质数的元素计入 A，其余计入 B，返回两和的绝对差；质数判定用试除法。
;
; System V AMD64 ABI

default rel

section .text
; edi = v -> eax 是否质数
sa_is_prime:
    cmp     edi, 2
    jl      .no
    mov     ecx, 2
.loop:
    mov     eax, ecx
    imul    eax, ecx
    cmp     eax, edi
    jg      .yes
    mov     eax, edi
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .no
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

global splitArray
splitArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    sub     rsp, 8
    mov     rbx, rdi
    mov     ebp, esi
    xor     r12, r12
    xor     r13, r13
    xor     ecx, ecx
.loop:
    cmp     ecx, ebp
    jge     .done
    mov     edi, ecx
    mov     [rsp], ecx
    call    sa_is_prime
    mov     ecx, [rsp]
    movsxd  rdx, dword [rbx + rcx * 4]
    test    eax, eax
    jz      .other
    add     r12, rdx
    jmp     .next
.other:
    add     r13, rdx
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r12
    sub     rax, r13
    jge     .ret
    neg     rax
.ret:
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
