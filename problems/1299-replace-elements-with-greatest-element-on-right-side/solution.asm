; LeetCode 1299. Replace Elements with Greatest Element on Right Side
; int *replaceElements(int *arr, int arrSize, int *returnSize)
; 从右往左扫描，用 max_right 保存当前元素右侧的最大值；
; 先把当前位置改成 max_right，再更新 max_right。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = returnSize

default rel

section .text
global replaceElements
replaceElements:
    mov     eax, esi
    mov     dword [rdx], eax        ; returnSize = arrSize
    cmp     esi, 0
    jle     .done

    lea     ecx, [rsi - 1]          ; i = n - 1
    mov     r8d, -1                 ; max_right = -1
.loop:
    test    ecx, ecx
    js      .done
    mov     r9d, dword [rdi + rcx*4]
    mov     dword [rdi + rcx*4], r8d
    cmp     r9d, r8d
    jle     .next
    mov     r8d, r9d
.next:
    dec     ecx
    jmp     .loop

.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
