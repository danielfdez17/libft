# ── libft

# * Library name
NAME = libft.a

LIBFT = $(BLUE)[$(NAME)]$(RESET)

# * Compiler and flags
MYCC = cc
WARNING_FLAGS = -Wall -Wextra -Werror
DEBUG_FLAGS = -g3 -fsanitize=address
# MYCFLAGS = -Wall -Wextra -Werror -g3 -fsanitize=address
CPPFLAGS = -I./inc -MMD -MP

BUILD_TYPE ?= release

ifeq ($(BUILD_TYPE),debug)
	OPT_FLAGS = -g3 -ggdb -O0 # Optimize for debugging, not for speed
else
	OPT_FLAGS = -O2 # Optimize for speed, but not at the cost of debuggability
endif

CFLAGS = $(WARNING_FLAGS) $(OPT_FLAGS)

# * Removal
RM = rm -rf

# * Archiver
AR = ar -rcs

NOPRINT += --no-print-directory

# * Source files
LIBFT_SOURCES_DIR = ./src/
LIBFT_SRCS = 		src/libft/ft_abs.c \
					src/libft/ft_atoi.c \
					src/libft/ft_atol.c \
					src/libft/ft_bzero.c \
					src/libft/ft_calloc.c \
					src/libft/ft_isalnum.c \
					src/libft/ft_isalpha.c \
					src/libft/ft_isascii.c \
					src/libft/ft_isdigit.c \
					src/libft/ft_isprint.c \
					src/libft/ft_itoa.c \
					src/libft/ft_lstadd_back.c \
					src/libft/ft_lstadd_front.c \
					src/libft/ft_lstclear.c \
					src/libft/ft_lstdelone.c \
					src/libft/ft_lstiter.c \
					src/libft/ft_lstlast.c \
					src/libft/ft_lstmap.c \
					src/libft/ft_lstnew.c \
					src/libft/ft_lstsize.c \
					src/libft/ft_max.c \
					src/libft/ft_memchr.c \
					src/libft/ft_memcmp.c \
					src/libft/ft_memcpy.c \
					src/libft/ft_memmove.c \
					src/libft/ft_memset.c \
					src/libft/ft_putchar_fd.c \
					src/libft/ft_putendl_fd.c \
					src/libft/ft_putnbr_fd.c \
					src/libft/ft_putstr_fd.c \
					src/libft/ft_split.c \
					src/libft/ft_strchr.c \
					src/libft/ft_strdup.c \
					src/libft/ft_striteri.c \
					src/libft/ft_strjoin.c \
					src/libft/ft_strlcat.c \
					src/libft/ft_strlcpy.c \
					src/libft/ft_strlen.c \
					src/libft/ft_strmapi.c \
					src/libft/ft_strncmp.c \
					src/libft/ft_strnstr.c \
					src/libft/ft_strrchr.c \
					src/libft/ft_strtrim.c \
					src/libft/ft_substr.c \
					src/libft/ft_swap.c \
					src/libft/ft_tolower.c \
					src/libft/ft_toupper.c

FT_PRINTF_SRCS =	src/ft_printf/ft_printf.c \
					src/ft_printf/ft_put_char.c \
					src/ft_printf/ft_put_hex.c \
					src/ft_printf/ft_put_int.c \
					src/ft_printf/ft_put_str.c \
					src/ft_printf/ft_put_uint.c

GNL_SRCS =			src/gnl/get_next_line.c \
					src/gnl/get_next_line_utils.c

SRCS = $(LIBFT_SRCS) \
	$(FT_PRINTF_SRCS) \
	$(GNL_SRCS)

# * Include files
INCLUDES_DIR = ./inc/

# * Object files
OBJ_DIR = obj
OBJS = $(addprefix $(OBJ_DIR)/,$(SRCS:.c=.o))
DEPS = $(addprefix $(OBJ_DIR)/,$(SRCS:.c=.d))
-include $(DEPS)

# Rules
# Links a .c to its .o file
$(OBJ_DIR)/%.o: %.c
	@mkdir -p $(dir $@)
	@$(MYCC) $(CFLAGS) $(CPPFLAGS) -c $< -o $@

.PHONY: all
all: ## Compiles the whole library
	@build_plan="$$($(MAKE) -s -n $(NAME) $(NOPRINT) 2>&1)"; status=$$?; \
	if [ $$status -ne 0 ]; then \
		printf "%s\n" "$$build_plan"; \
		exit $$status; \
	elif [ -n "$$build_plan" ]; then \
		$(MAKE) $(NAME) $(NOPRINT); \
	else \
		printf "%b\n" "$(SUCCESS) $(LIBFT) Everything is up to date"; \
	fi

$(NAME): $(OBJS)
	@$(RUN_AND_LOG) "$(SUCCESS) $(LIBFT) Built" -- $(AR) $(NAME) $(OBJS)

.PHONY: clean
clean: ## Removes the object and dependency files
	@$(RUN_AND_LOG) "$(SUCCESS) $(LIBFT) Object files removed" -- $(RM) $(OBJ_DIR)

.PHONY: fclean
fclean: ## Removes both object, dependency, and executable files
	@$(MAKE) $(NOPRINT) clean
	@$(RUN_AND_LOG) "$(SUCCESS) $(LIBFT) Removed" -- $(RM) $(NAME)

.PHONY: re
re: ## Rebuilds the library
	@$(MAKE) $(NOPRINT) fclean
	@$(RUN_AND_LOG) "$(SUCCESS) $(LIBFT) Rebuilt" -- $(MAKE) $(NOPRINT) all

.PHONY: norminette
norminette: ## Checks the code with Norminette
	$(call RUN_AND_LOG, norminette $(INCLUDES_DIR) $(LIBFT_SOURCES_DIR) | grep Error || echo "$(LIBFT) $(GREEN)Norminette passed!$(RESET)",$(LIBFT) $(BLUE)Norminette checked!$(RESET))

# .DEFAULT_GOAL := all
