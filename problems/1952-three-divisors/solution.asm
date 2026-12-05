; LeetCode 1952. Three Divisors
; bool isThree(int n)
; 枚举 1..sqrt(n) 的因子，统计因子总个数，判断是否恰好为 3。
;
; System V AMD64 ABI: edi = n, 返回值 eax (0/1)

default rel

section .text
global isThree
isThree:
    xor     r8d, r8d                ; 因子个数
    mov     ecx, 1

.loop:
    mov     eax, ecx
    imul    eax, ecx                ; i * i
    cmp     eax, edi
    jg      .done
    mov     eax, edi
    xor     edx, edx
    div     ecx                     ; eax = n / i, edx = n % i
    test    edx, edx
    jnz     .next

    mov     edx, ecx
    imul    edx, ecx
    cmp     edx, edi
    je      .one                    ; i == n/i，只算一个因子
    add     r8d, 2
    jmp     .next
.one:
    inc     r8d
.next:
    inc     ecx
    jmp     .loop

.done:
    xor     eax, eax
    cmp     r8d, 3
    sete    al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
