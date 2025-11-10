// https://codeforces.com/problemset/problem/750/A

void main() {
  List<String> input = '10 215'.split(' ');
  int n = int.parse(input[0]);
  int k = int.parse(input[1]);

  int totalContestTime = 240;
  int availableTime = totalContestTime - k;
  int solvedProblems = 0;

  for (int i = 1; i <= n; i++) {
    int timeNeeded = 5 * i;

    if (timeNeeded <= availableTime) {
      availableTime -= timeNeeded;
      solvedProblems++;
    } else {
      break;
    }
  }

  print(solvedProblems);
}
