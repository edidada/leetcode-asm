; LeetCode 3637. Trionic Array I
; bool isTrionic(int *nums, int numsSize)
; 存在 0 < p < q < n-1，使 [0..p] 严格递增、[p..q] 严格递减、[q..n-1] 严格递增。
; 三段都必须非空，因此直接沿三段扫描并检查严格性。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global isTrionic
isTrionic:
    ; 第一段：严格递增，最多到 n-2
    xor     eax, eax                ; p = 0
    lea     edx, [rsi - 2]
.p_loop:
    cmp     eax, edx
    jge     .p_done
    mov     ecx, [rdi + rax*4]
    cmp     ecx, [rdi + rax*4 + 4]
    jge     .p_done
    inc     eax
    jmp     .p_loop
.p_done:
    test    eax, eax
    jz      .false                  ; 第一段为空

    ; 第二段：严格递减
    mov     ecx, eax                ; q = p
    lea     edx, [rsi - 1]
.q_loop:
    cmp     ecx, edx
    jge     .q_done
    mov     r8d, [rdi + rcx*4]
    cmp     r8d, [rdi + rcx*4 + 4]
    jle     .q_done
    inc     ecx
    jmp     .q_loop
.q_done:
    cmp     ecx, eax
    je      .false                  ; 第二段为空
    cmp     ecx, edx
    je      .false                  ; 第三段为空

    ; 第三段：严格递增直到末尾
.third:
    cmp     ecx, edx
    jge     .true
    mov     r8d, [rdi + rcx*4]
    cmp     r8d, [rdi + rcx*4 + 4]
    jge     .false
    inc     ecx
    jmp     .third

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
