// Group Anagrams (LeetCode 49) - leetcode.com/problems/group-anagrams
// Approach: sort each word's letters to make a key; words with the same key go into the same dictionary group.
// Time: O(n * k log k), Space: O(n * k), where n is the number of words and k is the longest word length.

class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var groups: [String: [String]] = [:]

        for word in strs {
            let key = String(word.sorted())   // "tea" -> "aet"
            groups[key, default: []].append(word)
        }

        return Array(groups.values)
    }
}
