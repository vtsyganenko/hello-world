// CustomStringConvertible and description() are for print(Str) support
struct Str : CustomStringConvertible {
    private(set) var content: String

    init(_ content: String = "") {
        self.content = content
    }

    var length : Int {
        get { return self.content.count }
    }

    var description: String {
        return content
    }

    private func indexIsOk(_ index: Int) -> Bool {
        return index >= -self.content.count && index < self.content.count
    }

    private func indexesAreOk(_ from: Int, _ to: Int) -> Bool {
        guard indexIsOk(from) else { return false }
        guard to >= -self.content.count && to <= self.content.count else { return false }
        if (from >= 0 && to >= 0 || from < 0 && to <= 0) {
            return from < to
        }
        return false
    }

    // support negative indexes (like in Python), as example: 
    // "h  e  l  l  o"
    //  0  1  2  3  4
    // -5 -4 -3 -2 -1
    subscript (_ index: Int) -> Character? {
        get {
            guard indexIsOk(index) else { return nil }
            let i = index >= 0 ? content.index(content.startIndex, offsetBy: index)
                : content.index(content.startIndex, offsetBy: content.count + index)
            return content[i]
        }
        set {
            guard let newValue = newValue, indexIsOk(index) else { return }
            let i = index >= 0 ? content.index(content.startIndex, offsetBy: index)
                : content.index(content.startIndex, offsetBy: content.count + index)
            content.replaceSubrange(i...i, with: String(newValue))
        }
    }

    subscript (_ from: Int, _ to: Int) -> String? {
        get {
            guard indexesAreOk(from, to) else { return nil }
            if (from >= 0 && to >= 0) {
                let start = content.index(content.startIndex, offsetBy: from)
                let finish = content.index(content.startIndex, offsetBy: to)
                return String(content[start..<finish])
            }
            else {
                let _from = content.count + from
                let _to = content.count + to
                let start = content.index(content.startIndex, offsetBy: _from)
                let finish = content.index(content.startIndex, offsetBy: _to)
                return String(content[start..<finish])
            }
        }
        set {
            guard indexesAreOk(from, to) else { return }
            if let newValue = newValue {
                if (from >= 0 && to >= 0) {
                    let start = content.index(content.startIndex, offsetBy: from)
                    let finish = content.index(content.startIndex, offsetBy: to)
                    content.replaceSubrange(start..<finish, with: String(newValue))
                }
                else {
                    let _from = content.count + from
                    let _to = content.count + to
                    let start = content.index(content.startIndex, offsetBy: _from)
                    let finish = content.index(content.startIndex, offsetBy: _to)
                    content.replaceSubrange(start..<finish, with: String(newValue))
                }
            }
            
        }
    }

}
