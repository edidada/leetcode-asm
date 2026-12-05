; LeetCode 2160. Minimum Sum of Four Digit Number After Splitting Digits
; int minimumSum(int num)
; 取出四个数字并升序排序，把较小的两个数字放在十位，
; 较大的两个放在个位，得到和的最小值。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global minimumSum
minimumSum:
    sub     rsp, 16
    mov     eax, edi
    xor     ecx, ecx
    mov     r8d, 10
.extract:
    xor     edx, edx
    div     r8d
    mov     dword [rsp + rcx*4], edx
    inc     ecx
    test    eax, eax
    jnz     .extract

    mov     ecx, 1                  ; 对四个数字做插入排序
.sort:
    cmp     ecx, 4
    jge     .build
    mov     eax, dword [rsp + rcx*4]
    mov     edx, ecx
.shift:
    test    edx, edx
    jz      .place
    mov     r8d, dword [rsp + rdx*4 - 4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rsp + rdx*4], r8d
    dec     edx
    jmp     .shift
.place:
    mov     dword [rsp + rdx*4], eax
    inc     ecx
    jmp     .sort

.build:
    mov     eax, dword [rsp]        ; 最小两个数字作十位
    add     eax, dword [rsp + 4]
    imul    eax, eax, 10
    add     eax, dword [rsp + 8]    ; 另外两个作个位
    add     eax, dword [rsp + 12]
    add     rsp, 16
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
