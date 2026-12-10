; LeetCode 1344. Angle Between Hands of a Clock
; double angleClock(int hour, int minutes)
; 用"半度"为单位做整数运算避免浮点误差：时针 60*hour + minutes，分针 12*minutes，
; 取差值与 720 的补角中较小者，最后除以 2。
;
; System V AMD64 ABI: edi = hour, esi = minutes

default rel

section .rodata
half: dq 0x3fe0000000000000        ; 0.5

section .text
global angleClock
angleClock:
    mov     eax, edi                ; hour
    cmp     eax, 12
    jne     .ok
    xor     eax, eax                ; 12 点当作 0 点
.ok:
    imul    eax, 60
    add     eax, esi                ; 时针（半度单位）
    mov     edx, esi
    imul    edx, 12                 ; 分针（半度单位）
    sub     eax, edx
    mov     ecx, eax
    neg     ecx
    cmp     eax, 0
    cmovl   eax, ecx                ; 取绝对值
    mov     ecx, 720
    sub     ecx, eax
    cmp     eax, ecx
    cmovg   eax, ecx                ; 取较小角
    cvtsi2sd xmm0, eax
    mulsd   xmm0, [rel half]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits