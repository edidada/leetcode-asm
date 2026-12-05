; LeetCode 2806. Account Balance After Rounded Purchase
; int accountBalanceAfterPurchase(int purchaseAmount)
; 把消费金额四舍五入到最接近的 10（正好 5 时向上取整），
; 再用 100 减去该金额。
;
; System V AMD64 ABI: edi = purchaseAmount, 返回值 eax

default rel

section .text
global accountBalanceAfterPurchase
accountBalanceAfterPurchase:
    lea     eax, [rdi + 5]          ; 加 5 实现 .5 向上取整
    xor     edx, edx
    mov     ecx, 10
    div     ecx                     ; eax = 四舍五入后的十位数
    imul    eax, eax, 10
    mov     edx, 100
    sub     edx, eax
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
