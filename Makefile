NAME = minishell

CC = cc
CFLAGS = -Wall -Wextra -Werror

SRCS = main.c \
       utils.c \
       ft_utils.c \
       token.c \
       handling_tokenization.c \
       tokenizer_utils.c \
       command.c \
       command_utils.c \
       command_redirs.c \
       command_builder.c \
       syntax_validator.c \
       syntax_checks.c \
       variable_expander.c \
       expansion_helpers.c \
       expansion_utils.c \
       expansion_builder.c

OBJS = $(SRCS:.c=.o)

all: $(NAME)

$(NAME): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -lreadline -o $(NAME)

clean:
	rm -f $(OBJS)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
