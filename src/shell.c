#include <stdio.h>
#include <string.h>

int main(void) {
  int run = 1;
  char input[1024]; // buffer size

  while (run) {
    printf("$ ");

    // read input first
    if (fgets(input, sizeof(input), stdin) == NULL) {
      break;
    }

    // strip the trailing newline character
    input[strcspn(input, "\n")] = '\0';

    // handle exiting from shell
    if (strcmp(input, "exit") == 0) {
      run = 0;
    } else {
      printf("%s\n", input);
    }
  }

  return 0;
}
