#include <stdio.h>

int main(void) {
  printf("$ ");
  char input[10];
  fgets(input, sizeof(input), stdin);
  printf("You typed %s", input);
  return 0;
}
