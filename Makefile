NAME = libasm

SRC = ./ft_strlen.asm ./ft_putstr.asm ./ft_putchar.asm \
      ./ft_strcpy.asm ./ft_strdup.asm ./ft_putnbr.asm \
      ./ft_strcmp.asm ./ft_list_size.asm ./ft_list_remove_if.asm \
      ./ft_list_push_front.asm ./ft_write.asm ./ft_read.asm

OBJ = $(SRC:.asm=.o)

NASMFLAGS = -f elf64

all: $(NAME)

$(NAME): $(OBJ)
	ar rcs $(NAME).a $(OBJ)

%.o: %.asm
	nasm $(NASMFLAGS) $< -o $@

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME).a

c: all clean

re: fclean all
