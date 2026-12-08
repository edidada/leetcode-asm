# 3528. Unit Conversion I

[LeetCode](https://leetcode.com/problems/unit-conversion-i/)

## 思路

`conversions[i] = [source, target, factor]` 表示 `1 source = factor target`，这些有向边构成一棵以 0 为根的树。

从单位 0 开始 BFS：

```
result[0] = 1
result[target] = result[source] * factor % (1e9 + 7)
```

由于保证从 0 到每个单位都有唯一有向路径，每个节点只入队一次。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
