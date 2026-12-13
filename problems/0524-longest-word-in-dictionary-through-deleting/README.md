# 524. Longest Word in Dictionary through Deleting

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：逐个判断词典单词是否为 `s` 的子序列；满足条件的按「更长优先，等长取字典序更小」更新答案，没有则返回空串。
- 复杂度：时间 O(dictSize·|s|)，空间 O(1)。

## 测试

- "abpcplea"/["ale","apple","monkey","plea"] → "apple"；["a","b","c"] → "a"；["zzz"] → ""。