// https://codeforces.com/problemset/problem/1399/A

List<String> _mockInput = [
  '4', // Number of test cases
  '3', // case 1
  '1 2 3',
  '4', // case 2
  '1 5 2 3',
  '1', // case 3
  '7',
  '3', // case 4
  '1 1 1',
];

int _mockInputIndex = 0;

String _readLine() {
  if (_mockInputIndex < _mockInput.length) {
    return _mockInput[_mockInputIndex++];
  }

  throw Exception("Ran out of mock input lines.");
}

StringBuffer _mockOutputBuffer = StringBuffer();

void _print(String message) {
  _mockOutputBuffer.writeln(message);
}

void main() {
  int t = int.parse(_readLine());
  while (t-- > 0) {
    int n = int.parse(_readLine());
    List<int> a = _readLine().split(' ').map(int.parse).toList();

    a.sort();

    bool possible = true;
    for (int i = 0; i < n - 1; i++) {
      if (a[i + 1] - a[i] > 1) {
        possible = false;
        break;
      }
    }

    _print(possible ? "YES" : "NO");
  }

  print(_mockOutputBuffer.toString());
}
