; LeetCode 2591. Distribute Money to Maximum Children
; int distMoney(int money, int children)
; 先给每个孩子 1 美元，再尽量让更多孩子拿到完整的 8 美元。
; 需要处理两种边界：所有孩子都拿到 8 后还有余钱；以及最后剩下的孩子会拿到 4 美元。
;
; System V AMD64 ABI: edi = money, esi = children, 返回值 eax

default rel

section .text
global distMoney
distMoney:
    cmp     edi, esi
    jl      .impossible

    mov     eax, edi
    sub     eax, esi                ; 每人先分 1 美元
    xor     edx, edx
    mov     ecx, 7
    div     ecx                     ; eax = 完整 8 美元人数，edx = 余数

    cmp     eax, esi
    jg      .all_but_one            ; 钱太多，最多只能让 children-1 人拿到 8
    jne     .check_four
    test    edx, edx
    jnz     .all_but_one            ; 所有人都拿 8 后还有余钱，需要让出一人

.check_four:
    lea     ecx, [rsi - 1]
    cmp     eax, ecx
    jne     .done
    cmp     edx, 3
    jne     .done
    test    eax, eax
    jz      .done                   ; 没有孩子拿到 8 美元时不影响答案
    dec     eax                     ; 最后一个孩子会拿到 4 美元，让出一个名额
    ret

.all_but_one:
    lea     eax, [rsi - 1]
.done:
    ret

.impossible:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
