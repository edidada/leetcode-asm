# 2381. Shifting Letters II

[LeetCode](https://leetcode.com/problems/shifting-letters-ii/)

## 思路

每个操作都是对区间 `[l, r]` 中所有字符做一次 +1 或 -1，适合用差分数组。

对操作 `[l, r, direction]`：

- `diff[l] += delta`
- `diff[r + 1] -= delta`

其中前进为 `+1`，回退为 `-1`。处理完所有操作后求前缀和，得到每个位置的累计位移。把位移对 26 取模（先加一个足够大的 26 的倍数避免负数），再作用到原字符上即可。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
