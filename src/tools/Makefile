CC = gcc
LD = gcc
CFLAGS = -std=gnu99 -g -O3 -c
LDFLAGS = -g
INCLUDES = -I.. -I.
LIBS = 

DUMP_OBJS = dump10.o vtape.o

dump10: ${DUMP_OBJS}
	${CC} ${LDFLAGS} -o $@ ${DUMP_OBJS} ${LIBS}


# Build the standalone tape reader without the emulator debug hooks.
vtape.o: ../emu/vtape.c
	${CC} ${CFLAGS} ${INCLUDES} -o $@ $<

.c.o:
	${CC} ${CFLAGS} ${INCLUDES} $<

clean:
	@rm -f *.o dump10 dump10.exe
