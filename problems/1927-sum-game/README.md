# 1927. Sum Game

[LeetCode](https://leetcode.com/problems/sum-game/)

## 思路

Alice 希望两半数字和不同，Bob 希望相等，Alice 先手。统计：

- 左半数字和 `sL`、问号数 `qL`
- 右半数字和 `sR`、问号数 `qR`

若 `qL + qR` 为奇数，Alice 走最后一步，总能破坏相等，Alice 必胜。

否则 Bob 走最后一步。Bob 能保证相等当且仅当当前两半的和差恰好等于每个多余问号可贡献 9 的一半，即：

```
2 * (sL - sR) == 9 * (qR - qL)
```

满足该等式时返回 `false`，否则返回 `true`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
