NAME = libasm.a

SRC = ./ft_strlen.s ./ft_strcpy.s ./ft_strdup.s \
      ./ft_strcmp.s ./ft_write.s ./ft_read.s

SRC_BONUS = ./bonus/ft_list_size_bonus.s \
	    ./bonus/ft_list_remove_if_bonus.s \
	    ./bonus/ft_list_push_front_bonus.s

OBJ = $(SRC:.s=.o)

OBJ_BONUS = $(SRC_BONUS:.s=.o)

NASMFLAGS = -f elf64

GCCFLAGS = -Werror -Wextra -Wall

# Bonus flag to track if bonus was built
BONUS_FLAG = .bonus

all: $(NAME)

$(NAME): $(OBJ)
	ar rcs $@ $^
	@# Remove bonus flag when building mandatory only
	@rm -f $(BONUS_FLAG)  

%.o: %.s
	nasm $(NASMFLAGS) $< -o $@

# Bonus target depends on the flag file
bonus: $(BONUS_FLAG)

# Rule to create the bonus flag - only runs when needed
$(BONUS_FLAG): $(OBJ) $(OBJ_BONUS)
	ar rcs $(NAME) $^
	@touch $(BONUS_FLAG)

cmp1: $(NAME)
	gcc $(GCCFLAGS) main_m.c -L. -lasm

cmp2: $(BONUS_FLAG)
	gcc $(GCCFLAGS) main_b.c -L. -lasm

clean:
	rm -f $(OBJ) $(OBJ_BONUS) $(BONUS_FLAG)

fclean: clean
	rm -f $(NAME) a.out

re: fclean all

.PHONY: all clean fclean re bonus cmp1 cmp2
