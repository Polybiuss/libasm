NAME = condition

SRC = condition.s 	\

OBJ = $(SRC:.s=.o)

CC = nasm
CFLAGS = -f elf64
LD = ld

all : $(NAME)

%.o : %.s
	$(CC) $(CFLAGS) $< -o $@

$(NAME) : $(OBJ)
	$(LD) $(OBJ) -o $(NAME)

clean :
	rm -rf $(OBJ)

fclean : clean
	rm -rf $(NAME)

re : fclean all

.PHONY : all clean fclean re