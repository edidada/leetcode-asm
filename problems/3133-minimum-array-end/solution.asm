; LeetCode 3133. Minimum Array End
; long long minEnd(int n, int x)
; 数组首项为 x，且后一项是前一项的超集（按位与后仍为前一项），
; 因此 nums[n-1] 的最小值就是把 n-1 的二进制位依次填入 x 的 0 位。
;
; System V AMD64 ABI: edi = n, esi = x, 返回值 rax

default rel

section .text
global minEnd
minEnd:
    mov     r9d, edi
    dec     r9                      ; m = n - 1
    mov     r8d, esi                ; result = x
    xor     edx, edx                ; 结果中的位下标
.loop:
    test    r9, r9
    jz      .done
    bt      r8, rdx
    jc      .next                   ; x 中已是 1 的位跳过
    mov     rax, r9
    and     eax, 1
    test    eax, eax
    jz      .skip
    bts     r8, rdx
.skip:
    shr     r9, 1
.next:
    inc     edx
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
