# 1282. Group the People Given the Group Size They Belong To

[LeetCode](https://leetcode.com/problems/group-the-people-given-the-group-size-they-belong-to/)

## 思路

按组大小从小到大枚举：把 `groupSizes[i] == s` 的人依次追加，凑满 s 人就切成一组，天然满足每个组内成员人数一致。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
