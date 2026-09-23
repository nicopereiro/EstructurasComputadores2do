#include <stdlib.h>

#define N 1024

struct patient {
  char name[256];
  int delay;
  char diagnose[1024];
};

struct patient waitlist[N];

int main() {
  float avg = 0;
  srand(12345);

  for (int i=0; i<N; i++) {
      waitlist[i].delay = rand()%30 + 15; 
  }

  for (int j=0; j<N; j++) {
      avg += waitlist[j].delay; 
  }
  avg /= N;

  return 0;
}