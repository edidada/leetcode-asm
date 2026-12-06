# 2295. Replace Elements in an Array

[LeetCode](https://leetcode.com/problems/replace-elements-in-an-array/)

## 思路

每次操作 `[oldValue, newValue]` 需要先把 `oldValue` 替换成 `newValue`，所以必须快速知道某个值当前在数组中的下标。

使用一个开放寻址哈希表维护「值 -> 下标」：

1. 先把初始数组的所有值及其下标插入哈希表；
2. 对每个操作，查出旧值的下标，把该位置改成新值；
3. 再把新值和新下标插入哈希表。

线性探测处理冲突；被替换掉的旧值即使留下过期记录，也不影响后续查询。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
