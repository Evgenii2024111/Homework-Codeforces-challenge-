// https://codeforces.com/problemset/problem/1915/A

List<String> _mockInput = ['3', '1 2 1', '5 5 10', '7 8 8'];
int _inputIndex = 0;

String _readLineMock() {
  if (_inputIndex < _mockInput.length) {
    return _mockInput[_inputIndex++];
  }
  throw StateError('End of mock input reached. No more lines to read ');
}

List<String> _mockOutput = [];

void _printMock(dynamic object) {
  _mockOutput.add(object.toString());
}

void main() {
  int t = int.parse(_readLineMock());

  for (int i = 0; i < t; i++) {
    List<String> input = _readLineMock().split(' ');
    int a = int.parse(input[0]);
    int b = int.parse(input[1]);
    int c = int.parse(input[2]);

    if (a == b) {
      _printMock(c);
    } else if (a == c) {
      _printMock(b);
    } else {
      _printMock(a);
    }
  }

  print(' Collected Output ');
  if (_mockOutput.isEmpty) {
    print('(No output generated)');
  } else {
    _mockOutput.forEach(print);
  }
  print(' End Collected Output ');
}

// List<String> _mockInput = ['2', '1 2 2']; // Only 1 test case worth of data
// int _inputIndex = 0;

// String _readLineMock() {
//   if (_inputIndex < _mockInput.length) {
//     return _mockInput[_inputIndex++];
//   }
//   throw StateError('End of mock input reached. No more lines to read');
// }

// List<String> _mockOutput = [];

// void _printMock(dynamic object) {
//   _mockOutput.add(object.toString());
// }

// void main() {
//   try {
//     // Read number of test cases
//     int t = int.parse(_readLineMock()); // Reads '2' - expects 2 test cases

//     for (int i = 0; i < t; i++) {
//       List<String> input = _readLineMock().split(' ');
//       int a = int.parse(input[0]);
//       int b = int.parse(input[1]);
//       int c = int.parse(input[2]);

//       if (a == b) {
//         _printMock(c);
//       } else if (a == c) {
//         _printMock(b);
//       } else {
//         _printMock(a);
//       }
//     }

//     print(' Collected Output ');
//     if (_mockOutput.isEmpty) {
//       print('(No output generated)');
//     } else {
//       _mockOutput.forEach(print);
//     }
//     print(' End Collected Output ');
//   } catch (e) {
//     print('Error occurred: $e');
//   }
// }
