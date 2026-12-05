; LeetCode 2011. Final Value of Variable After Performing Operations
; int finalValueAfterOperations(char **operations, int operationsSize)
; 每个操作形如 "++X" / "X++" / "--X" / "X--"，看第 2 个字符即可判断加减。
;
; System V AMD64 ABI: rdi = operations, esi = operationsSize, 返回值 eax

default rel

section .text
global finalValueAfterOperations
finalValueAfterOperations:
    xor     eax, eax                ; x
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     rdx, qword [rdi + rcx*8]
    cmp     byte [rdx + 1], '+'
    je      .increment
    dec     eax
    jmp     .next
.increment:
    inc     eax
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
