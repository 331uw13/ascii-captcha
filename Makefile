FLAGS = -O2 -Wall -Wextra
CC = gcc

TARGET_NAME = test

SRC  = main.c ascii_captcha.c

OBJS = $(SRC:.c=.o)

all: $(TARGET_NAME)


%.o: %.c
	$(CC) $(FLAGS) -c $< -o $@ 

$(TARGET_NAME): $(OBJS)
	$(CC) $(OBJS) -o $@ $(FLAGS) -lm

clean:
	rm $(OBJS) $(TARGET_NAME)

.PHONY: all clean

