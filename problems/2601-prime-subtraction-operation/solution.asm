; LeetCode 2601. Prime Subtraction Operation
; bool primeSubOperation(int *nums, int numsSize)
; 从右往左贪心。为了让前一个数更容易处理，当前位置的结果应尽可能大，但仍小于后一个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 1
ps_sieve: resb 1001

section .text
global primeSubOperation
primeSubOperation:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    lea     rbx, [rel ps_sieve]

    ; 埃氏筛生成 0..1000 的素数表
    mov     rdi, rbx
    mov     al, 1
    mov     ecx, 1001
    rep stosb
    mov     byte [rbx], 0
    mov     byte [rbx + 1], 0
    mov     ecx, 2
.sieve_outer:
    cmp     ecx, 1001
    jge     .sieve_done
    cmp     byte [rbx + rcx], 0
    je      .sieve_next
    mov     edx, ecx
    imul    edx, ecx
    cmp     edx, 1000
    jg      .sieve_next
.mark:
    mov     byte [rbx + rdx], 0
    add     edx, ecx
    cmp     edx, 1000
    jle     .mark
.sieve_next:
    inc     ecx
    jmp     .sieve_outer
.sieve_done:
    test    r13d, r13d
    jle     .good

    mov     r15d, r13d
    dec     r15d                    ; i = n - 2
    mov     r14d, dword [r12 + r13*4 - 4] ; next = nums[n-1]

.loop:
    cmp     r15d, 0
    jl      .good
    mov     eax, dword [r12 + r15*4] ; current
    cmp     eax, r14d
    jl      .no_op

    ; 需要找最小素数 p，使 current - p < next
    mov     edx, eax
    sub     edx, r14d               ; current - next >= 0
    inc     edx                     ; p 从 diff+1 开始
.find_prime:
    cmp     edx, eax
    jge     .bad                    ; p 必须严格小于 current
    cmp     byte [rbx + rdx], 0
    jne     .found
    inc     edx
    jmp     .find_prime
.found:
    sub     eax, edx
.no_op:
    mov     r14d, eax
    dec     r15d
    jmp     .loop

.good:
    mov     eax, 1
    jmp     .done
.bad:
    xor     eax, eax
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
