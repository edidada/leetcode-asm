# LeetCode 2038. Remove Colored Pieces if Both Neighbors are the Same Color
# bool winnerOfGame(char *colors)
# 统计 Alice（AAA）和 Bob（BBB）各自还能删掉的棋子数，多者获胜。
#
# System V AMD64 ABI: rdi = colors

    .text
    .globl  winnerOfGame
    .type   winnerOfGame, @function
winnerOfGame:
    xorl    %r8d, %r8d              # Alice moves
    xorl    %r9d, %r9d              # Bob moves
    movl    $1, %ecx

.Lwg_loop:
    cmpb    $0, (%rdi,%rcx)
    je      .Lwg_done
    cmpb    $0, 1(%rdi,%rcx)
    je      .Lwg_done
    movb    (%rdi,%rcx), %dl
    movb    -1(%rdi,%rcx), %al
    cmpb    %dl, %al
    jne     .Lwg_next
    cmpb    1(%rdi,%rcx), %dl
    jne     .Lwg_next
    cmpb    $65, %dl                # 'A'
    jne     .Lwg_bob
    incl    %r8d
    jmp     .Lwg_next
.Lwg_bob:
    incl    %r9d
.Lwg_next:
    incl    %ecx
    jmp     .Lwg_loop

.Lwg_done:
    xorl    %eax, %eax
    cmpl    %r9d, %r8d
    setg    %al
    ret
    .size   winnerOfGame, .-winnerOfGame

    .section .note.GNU-stack,"",@progbits