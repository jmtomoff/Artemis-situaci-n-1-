CC = gcc
CFLAGS = -Wall -Wextra -std=c99
OBJS = main.o simulador.o validaciones.o

artemis: $(OBJS)
	$(CC) $(OBJS) -o artemis -lm

$(OBJS): simulador.h validaciones.h

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f *.o artemis
